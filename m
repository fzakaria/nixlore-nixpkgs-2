From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnote: init at v44.0
Date: Thu, 11 May 2023 01:26:20 +0000
Message-ID: <230423.c1543043539@nixpkgs.nixlore.dev>
In-Reply-To: <230423@nixpkgs.nixlore.dev>
References: <230423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230423#issuecomment-1543043539
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> move ... the `callPackage` to gnome's default.nix

No I think. We prefer new GNOME package [goes to top-level](https://github.com/NixOS/nixpkgs/pull/211138#discussion_r1071550374).

> move `gnote` to `pkgs/desktops/gnome/apps`

I don't aware of restrictions on this, the only difference should be `pkgs/desktops/gnome` has a CODEOWNER so `@jtojnar` will be requested for review :see_no_evil:
