From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamviewer: fix #96633, #44307 and #97148 + 15.15.5 -> 15.18.5 -> 15.22.3
Date: Tue, 05 Oct 2021 20:31:08 +0000
Message-ID: <140076.rc722658020@nixpkgs.nixlore.dev>
In-Reply-To: <140076.patch.975ab7f3a02a@nixpkgs.nixlore.dev>
References: <140076@nixpkgs.nixlore.dev> <140076.patch.975ab7f3a02a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140076#discussion_r722658020
X-GitHub-Login: SuperSandro2000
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

```suggestion
    sha256 = "03m8k6qr3mgylik1gqi8qlm0dngb3vf4p6gdwd5hyvz7gh5mdm2r";
```
