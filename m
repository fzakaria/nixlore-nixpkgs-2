From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alloy: add alloy 6
Date: Wed, 10 Nov 2021 16:05:49 +0000
Message-ID: <145305.rc746740955@nixpkgs.nixlore.dev>
In-Reply-To: <145305.patch.a18ceb42152e@nixpkgs.nixlore.dev>
References: <145305@nixpkgs.nixlore.dev> <145305.patch.a18ceb42152e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145305#discussion_r746740955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
> @@ -50,20 +50,20 @@ let generic = { major, version, src }:
>    };
>  
>  in rec {
> -  alloy4 = let version = "4.2_2015-02-22"; in generic {
> -    major = "4";
> +  alloy5 = let version = "5.1.0"; in generic {
> +    major = "5";
>      inherit version;

```suggestion
  alloy5 = generic rec {
    version = "5.1.0"
```
This can be replaced with ``lib.versions.major version``.
