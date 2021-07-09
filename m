From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko Matrix client with with Spaces support
Date: Fri, 09 Jul 2021 08:58:26 +0000
Message-ID: <129715.rc666790852@nixpkgs.nixlore.dev>
In-Reply-To: <129715.patch.27e470bf7d99@nixpkgs.nixlore.dev>
References: <129715@nixpkgs.nixlore.dev> <129715.patch.27e470bf7d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129715#discussion_r666790852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -69,8 +83,13 @@ mkDerivation rec {
>        libnice
>      ]);
>  
> +  preConfigure = ''

```suggestion
  postPatch = ''
```
