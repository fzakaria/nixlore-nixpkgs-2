From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drone: add website
Date: Sun, 29 Jan 2023 22:16:50 +0000
Message-ID: <213447.rc1090060947@nixpkgs.nixlore.dev>
In-Reply-To: <213447.patch.743e8d1cbfaa@nixpkgs.nixlore.dev>
References: <213447@nixpkgs.nixlore.dev> <213447.patch.743e8d1cbfaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213447#discussion_r1090060947
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/drone/default.nix b/pkgs/development/tools/continuous-integration/drone/default.nix
> @@ -22,8 +22,9 @@ buildGoModule rec {
>    doCheck = false;
>  
>    meta = with lib; {
> +    description = "Continuous Integration platform built on container technology";
> +    website = "https://github.com/harness/drone";

```suggestion
    homepage = "https://github.com/harness/drone";
```
