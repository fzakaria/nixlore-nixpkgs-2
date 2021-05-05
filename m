From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] segger-jlink: init at 7.20
Date: Wed, 05 May 2021 19:37:14 +0000
Message-ID: <121601.c832955872@nixpkgs.nixlore.dev>
In-Reply-To: <121601@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601#issuecomment-832955872
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I was writing a flake for this at some point, with an intent to later submit it to nixpkgs. I pushed what I have to a [repo](https://github.com/liff/j-link-flake/blob/main/pkgs/j-link/default.nix).

You could consider adding the [desktop items](https://github.com/liff/j-link-flake/blob/main/pkgs/j-link/default.nix#L39-L114), which I “stole” from the Windows/macOS packages. Unfortunately the Linux packages do not come with icon(s) for the items. There’s one in Windows and macOS package but it’s generic and low resolution.

Another issue is that you may want to prefer the bundled Qt4 libraries to the ones from nixpkgs. IIRC the UI looks a bit crappier, especially on HiDPI, when using qt4 from nixpkgs. Maybe Segger has modified their Qt or something 🤷🏻. At least check out if it makes any difference on your system, and on 7.20.
