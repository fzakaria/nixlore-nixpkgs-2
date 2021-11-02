From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs/applications: switch to fetchFromGitHub part 1
Date: Tue, 02 Nov 2021 14:38:26 +0000
Message-ID: <144241.rc741128464@nixpkgs.nixlore.dev>
In-Reply-To: <144241.patch.51d7d7620660@nixpkgs.nixlore.dev>
References: <144241@nixpkgs.nixlore.dev> <144241.patch.51d7d7620660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144241#discussion_r741128464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/scudcloud/default.nix b/pkgs/applications/networking/instant-messengers/scudcloud/default.nix
> @@ -1,12 +1,15 @@
> -{ lib, fetchurl, python3Packages }:
> +{ lib, fetchFromGitHub, python3Packages }:
>  
>  let version = "1.63";

```suggestion
```
