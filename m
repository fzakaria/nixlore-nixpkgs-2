From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.semantics: init
Date: Wed, 23 Jun 2021 06:17:18 +0000
Message-ID: <127537.rc656790475@nixpkgs.nixlore.dev>
In-Reply-To: <127537.patch.404630349f5d@nixpkgs.nixlore.dev>
References: <127537@nixpkgs.nixlore.dev> <127537.patch.404630349f5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127537#discussion_r656790475
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/semantics/default.nix b/pkgs/development/coq-modules/semantics/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  defaultVersion = with versions; switch coq.coq-version [
> +    { case = isGe "8.13"; out = "8.13.0"; }
> +    { case = "8.11"; out = "8.11.1"; }
> +    { case = "8.9"; out = "8.9.0"; }
> +    { case = "8.8"; out = "8.8.0"; }
> +    { case = "8.7"; out = "8.7.0"; }
> +    { case = "8.6"; out = "8.6.0"; }
> +    { case = "8.5"; out = "8.5.0"; }

```suggestion
```
