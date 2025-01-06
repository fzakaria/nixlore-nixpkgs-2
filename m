From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace gnome-keyring ssh-agent by gcr
Date: Mon, 06 Jan 2025 18:19:02 +0000
Message-ID: <140824.c2573660493@nixpkgs.nixlore.dev>
In-Reply-To: <140824@nixpkgs.nixlore.dev>
References: <140824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140824#issuecomment-2573660493
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We just have not gotten around to switching from the agent in `gnome-keyring` to `gcr` yet.

It will require removing the options:

https://github.com/NixOS/nixpkgs/blob/3a4eefe5fb2c143658db47ad28eab634472d978a/pkgs/development/libraries/gcr/4.nix#L83-L85

https://github.com/NixOS/nixpkgs/blob/3a4eefe5fb2c143658db47ad28eab634472d978a/pkgs/by-name/gn/gnome-keyring/package.nix#L67-L69

And probably updating some NixOS modules.

And then testing.
