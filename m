From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-list.nix: add ocaml
Date: Wed, 11 Oct 2023 15:54:27 +0000
Message-ID: <260469.rc1355293643@nixpkgs.nixlore.dev>
In-Reply-To: <260469.patch.a3a74c2e8e4f@nixpkgs.nixlore.dev>
References: <260469@nixpkgs.nixlore.dev> <260469.patch.a3a74c2e8e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260469#discussion_r1355293643
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -682,6 +682,15 @@ with lib.maintainers; {
>      shortName = "Numtide team";
>    };
>  
> +  ocaml = {
> +    githubTeams = [
> +      "ocaml"
> +    ];
> +    scope = "Maintain the ocaml compiler and package set.";

```suggestion
    scope = "Maintain the OCaml compiler and package set.";
```
