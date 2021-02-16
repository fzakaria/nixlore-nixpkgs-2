From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 01:02:44 +0000
Message-ID: <113244.rc576490129@nixpkgs.nixlore.dev>
In-Reply-To: <113244.r590822717@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.r590822717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r576490129
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/builds.nix b/pkgs/applications/version-management/sourcehut/builds.nix
> @@ -1,16 +1,16 @@
> [...]
> +  version = "0.64.8";
>  
>    buildWorker = src: buildGoModule {
>      inherit src version;
>      pname = "builds-sr-ht-worker";
>  
> -    vendorSha256 = "1sbcjp93gb0c4p7dd1gjhmhwr1pygxvrrzp954j2fvxvi38w6571";
> +    vendorSha256 = "sha256:1sbcjp93gb0c4p7dd1gjhmhwr1pygxvrrzp954j2fvxvi38w6571";

```suggestion
    vendorSha256 = "1sbcjp93gb0c4p7dd1gjhmhwr1pygxvrrzp954j2fvxvi38w6571";
```
