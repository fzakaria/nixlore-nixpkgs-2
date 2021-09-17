From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: Add updateScript + bump
Date: Fri, 17 Sep 2021 15:32:57 +0000
Message-ID: <137832.rc711157484@nixpkgs.nixlore.dev>
In-Reply-To: <137832.patch.ff7905256c42@nixpkgs.nixlore.dev>
References: <137832@nixpkgs.nixlore.dev> <137832.patch.ff7905256c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137832#discussion_r711157484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -1,19 +1,20 @@
> [...]
> +    sha256 = "0ypn0m81lbhx45y0ajpgk7id9g47l1gnihvqdjxw5m1j2hdwjdzr";
>    };
>  
>    jar = fetchurl {
> -    url = "https://github.com/clojure-lsp/clojure-lsp/releases/download/${version}/clojure-lsp.jar";
> -    sha256 = "0ahrlqzyz3mgfx8w9w49172pb3dipq0hwwzk2yasqzcp1fi6jm80";
> +    url =
> +      "https://github.com/clojure-lsp/clojure-lsp/releases/download/${version}/clojure-lsp.jar";

```suggestion
    url = "https://github.com/clojure-lsp/clojure-lsp/releases/download/${version}/clojure-lsp.jar";
```
