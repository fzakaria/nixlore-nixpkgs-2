From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Wed, 28 Apr 2021 12:08:27 +0000
Message-ID: <120763.rc622111906@nixpkgs.nixlore.dev>
In-Reply-To: <120763.r646964941@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev> <120763.r646964941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r622111906
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/roswell/default.nix b/pkgs/development/roswell/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ sbcl ]} --argv0 ros
> +  '';
> +
> +  nativeBuildInputs = [ autoreconfHook makeWrapper ];
> +  buildInputs = [ sbcl curl ];
> +
> +  meta = with lib; {
> +    description = "Roswell is a Lisp implementation installer/manager, launcher, and much more!";

[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/e7e72e070b9a82730e97134bf33d6a7e608a6bf3/.github/CONTRIBUTING.md):

> `meta.description` should:
>   - […]
>   - Not have a period at the end.

It's an exclamation mark in your case but I'd extend that guideline to punctuation marks in general.

```suggestion
    description = "Roswell is a Lisp implementation installer/manager, launcher, and much more";
```
