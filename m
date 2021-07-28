From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.graph-theory: init at 0.9
Date: Wed, 28 Jul 2021 12:00:30 +0000
Message-ID: <130624.rc678233852@nixpkgs.nixlore.dev>
In-Reply-To: <130624.rc672211370@nixpkgs.nixlore.dev>
References: <130624@nixpkgs.nixlore.dev> <130624.rc672211370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130624#discussion_r678233852
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/graph-theory/default.nix b/pkgs/development/coq-modules/graph-theory/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  release."0.9".sha256 = "sha256-Hl3JS9YERD8QQziXqZ9DqLHKp63RKI9HxoFYWSkJQZI=";
> +
> +  releaseRev = v: "v${v}";
> +
> +  inherit version;
> +  defaultVersion = with versions; switch coq.coq-version [
> +    { case = isGe "8.12"; out = "0.9"; }

```suggestion
    { case = isGe "8.13"; out = "0.9"; }
```
