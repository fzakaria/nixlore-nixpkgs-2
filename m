From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haruna: 0.7.3 -> 0.8.0
Date: Fri, 17 Jun 2022 09:38:15 +0000
Message-ID: <171527.rc899952662@nixpkgs.nixlore.dev>
In-Reply-To: <171527.patch.00e2f8e63c10@nixpkgs.nixlore.dev>
References: <171527@nixpkgs.nixlore.dev> <171527.patch.00e2f8e63c10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171527#discussion_r899952662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/haruna/default.nix b/pkgs/applications/video/haruna/default.nix
> @@ -6,69 +6,68 @@
> [...]
>  }:
>  
>  mkDerivation rec {
>    pname = "haruna";
> -  version = "0.7.3";
> +  version = "0.8.0";
>  
>    src = fetchFromGitLab {

```suggestion
  src = fetchFromGitLab {
    domain = "invent.kde.org";
```
