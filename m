From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: Respect NIXOS_OZONE_WL
Date: Thu, 28 Mar 2024 08:31:19 +0000
Message-ID: <250178.c2024664370@nixpkgs.nixlore.dev>
In-Reply-To: <250178@nixpkgs.nixlore.dev>
References: <250178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250178#issuecomment-2024664370
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy I don’t really understand why this is needed since it’s currently working fine (well, at least for me). BTW I’m on Wayland/Gnome.

However, the app is also working fine with these changes, so I guess it _should_ be ok.

Are we sure that we need to set these options though? Looking at the [recipe in the source repository](https://github.com/hacker1024/nixpkgs/blob/9b3d2a0c370a0d58e00f186c0b320df917475522/pkgs/applications/version-management/gitkraken/default.nix#L13) for this PR, I can see that the version is quite old (9.5.1 released on June 2023).
My point being that it would be great to know what motivated this change in the first place.
