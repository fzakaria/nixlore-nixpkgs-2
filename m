From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamviewer: fix #96633, #44307 and #97148 + 15.15.5 -> 15.18.5 -> 15.22.3
Date: Tue, 12 Oct 2021 13:51:51 +0000
Message-ID: <140076.rc727159481@nixpkgs.nixlore.dev>
In-Reply-To: <140076.rc722658020@nixpkgs.nixlore.dev>
References: <140076@nixpkgs.nixlore.dev> <140076.rc722658020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140076#discussion_r727159481
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -1,16 +1,16 @@
> [...]
>    pname = "teamviewer";
> -  version = "15.15.5";
> +  version = "15.18.5";
>  
>    src = fetchurl {
>      url = "https://dl.tvcdn.de/download/linux/version_15x/teamviewer_${version}_amd64.deb";
> -    sha256 = "sha256-H/CSc2RcjI+Fm8awYcXm3ioAJpbSNEMwGVrTozMux3A=";
> +    sha256 = "sha256:03m8k6qr3mgylik1gqi8qlm0dngb3vf4p6gdwd5hyvz7gh5mdm2r";

Done.
