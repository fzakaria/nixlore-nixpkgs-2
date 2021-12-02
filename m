From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunnyfetch: unstable-2021-06-19 -> 0.2.0
Date: Thu, 02 Dec 2021 00:32:39 +0000
Message-ID: <148223.rc760675706@nixpkgs.nixlore.dev>
In-Reply-To: <148223.r820939586@nixpkgs.nixlore.dev>
References: <148223@nixpkgs.nixlore.dev> <148223.r820939586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148223#discussion_r760675706
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bunnyfetch/default.nix b/pkgs/tools/misc/bunnyfetch/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoModule rec {
>    pname = "bunnyfetch";
> -  version = "unstable-2021-06-19";
> +  version = "v0.2.0";

```suggestion
  version = "0.2.0";
```
