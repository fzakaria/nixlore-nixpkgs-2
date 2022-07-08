From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.happy-eyeballs: 0.1.3 -> 0.3.0
Date: Fri, 08 Jul 2022 15:39:50 +0000
Message-ID: <180724.rc916936587@nixpkgs.nixlore.dev>
In-Reply-To: <180724.patch.ba35c251d390@nixpkgs.nixlore.dev>
References: <180724@nixpkgs.nixlore.dev> <180724.patch.ba35c251d390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180724#discussion_r916936587
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/default.nix b/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
> @@ -4,16 +4,18 @@
> [...]
> -    sha256 = "sha256:0ns1bxcmx0rkq4am6vl2aargdzkfhria8sfmgnh8dgzvvj93cc1c";
> +    sha256 = "17mnid1gvq1ml1zmqzn0m6jmrqw4kqdrjqrdsrphl5kxxyhs03m6";
>    };
>  
> -  propagatedBuildInputs = [
> +  strictDeps = true;
> +
> +  buildInputs = [

```suggestion
  propagatedBuildInputs = [
```
"domain-name duration fmt ipaddr logs" should be propagated.
