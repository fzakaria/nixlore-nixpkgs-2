From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2022 -> 2023
Date: Fri, 06 Oct 2023 20:43:47 +0000
Message-ID: <243497.rc1349306498@nixpkgs.nixlore.dev>
In-Reply-To: <243497.patch.b910a66c610e@nixpkgs.nixlore.dev>
References: <243497@nixpkgs.nixlore.dev> <243497.patch.b910a66c610e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243497#discussion_r1349306498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/naproche/default.nix b/pkgs/applications/science/logic/naproche/default.nix
> @@ -2,13 +2,13 @@
>  
>  with haskellPackages; mkDerivation {
>    pname = "Naproche-SAD";
> -  version = "2022-10-24";
> +  version = "2023-07-11";

```suggestion
  version = "unstable-2023-07-11";
```
