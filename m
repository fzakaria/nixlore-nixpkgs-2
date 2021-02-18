From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natron: 2.1.9 -> 2.3.15
Date: Thu, 18 Feb 2021 02:03:43 +0000
Message-ID: <113314.rc578074247@nixpkgs.nixlore.dev>
In-Reply-To: <113314.patch.7e084ddffe68@nixpkgs.nixlore.dev>
References: <113314@nixpkgs.nixlore.dev> <113314.patch.7e084ddffe68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113314#discussion_r578074247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
> @@ -65,32 +70,35 @@ let
> [...]
>      ({
>        pluginName = "misc";
> -      sha256 = "02h79jrll0c17azxj16as1mks3lmypm4m3da4mms9sg31l3n82qi";
> +      sha256 = "XkdQyWI9ilF6IoP3yuHulNUZRPLX1m4lq/+RbXsrFEQ=";
>        buildInputs = [
>          libGL
>        ];
>        preConfigure = ''

```suggestion
      postPatch = ''
```
