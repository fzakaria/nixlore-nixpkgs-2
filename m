From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] times-newer-roman: init at 2018-09-11
Date: Fri, 18 Jun 2021 10:03:24 +0000
Message-ID: <127262.rc654307808@nixpkgs.nixlore.dev>
In-Reply-To: <127262.patch.c0e4d8744a99@nixpkgs.nixlore.dev>
References: <127262@nixpkgs.nixlore.dev> <127262.patch.c0e4d8744a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127262#discussion_r654307808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/times-newer-roman/default.nix b/pkgs/data/fonts/times-newer-roman/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +let
> +  version = "unstable-2018-09-11";
> +in
> +fetchzip {
> +  name = "times-newer-roman-${version}";
> +
> +  url = "https://timesnewerroman.com/assets/TimesNewerRoman.zip";

Can we upload this to web.archive.org to get a stable URL?
