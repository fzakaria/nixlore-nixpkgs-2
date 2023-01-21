From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: fix backticks in Markdown descriptions
Date: Sat, 21 Jan 2023 16:21:21 +0000
Message-ID: <211911.rc1083307207@nixpkgs.nixlore.dev>
In-Reply-To: <211911.patch.d216e747108b@nixpkgs.nixlore.dev>
References: <211911@nixpkgs.nixlore.dev> <211911.patch.d216e747108b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211911#discussion_r1083307207
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/manpage-urls.json b/doc/manpage-urls.json
> @@ -1,5 +1,7 @@
>  {
> -  "nix.conf(5)": "https://nixos.org/manual/nix/stable/#sec-conf-file",
> +  "mpd(1)": "https://mpd.readthedocs.io/en/latest/mpd.1.html",
> +  "mpd.conf(5)": "https://mpd.readthedocs.io/en/latest/mpd.conf.5.html",
> +  "nix.conf(5)": "https://nixos.org/manual/nix/stable/command-ref/conf-file.html",

maybe change the commit message to `doc/manpage-urls.json: add mpd, nix.conf` for clarity
