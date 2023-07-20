From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: 2022.12.19 -> 2023.07.17
Date: Thu, 20 Jul 2023 15:08:28 +0000
Message-ID: <222046.rc1269605496@nixpkgs.nixlore.dev>
In-Reply-To: <222046.patch.2af84e4c17fe@nixpkgs.nixlore.dev>
References: <222046@nixpkgs.nixlore.dev> <222046.patch.2af84e4c17fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222046#discussion_r1269605496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pwndbg/default.nix b/pkgs/development/tools/misc/pwndbg/default.nix
> @@ -27,14 +30,14 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "pwndbg";
>      repo = "pwndbg";
>      rev = version;
> -    sha256 = "sha256-pyY2bMasd6GaJZZjLF48SvkKUBw3XfVa0g3Q0LiEi4k=";
> +    sha256 = "sha256-HElzkHv94tEVq1mUeNo75Ja7yMaup2CIh96nWivkkjg=";
>      fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    hash = "sha256-HElzkHv94tEVq1mUeNo75Ja7yMaup2CIh96nWivkkjg=";
```
