From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure-lsp: 2022.01.22 -> 2022.02.01
Date: Tue, 01 Feb 2022 17:48:50 +0000
Message-ID: <157723.rc796849973@nixpkgs.nixlore.dev>
In-Reply-To: <157723.rc796847237@nixpkgs.nixlore.dev>
References: <157723@nixpkgs.nixlore.dev> <157723.rc796847237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157723#discussion_r796849973
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -2,18 +2,18 @@
> [...]
>  
>    jar = fetchurl {
>      url = "https://github.com/clojure-lsp/clojure-lsp/releases/download/${version}/clojure-lsp-standalone.jar";
> -    sha256 = "sha256-le0+ZmGyhM/UfGUV05FHyx5PlARxL/T2aC8UhiPYjxw";
> +    sha256 = "sha256-gIG8sjf55aRo4xI/RFrxhzLSD6RHzn/YGG9+gWrXcgE=";
>    };
>  
>    # https://github.com/clojure-lsp/clojure-lsp/blob/2022.01.22-01.31.09/cli/graalvm/native-unix-compile.sh#L18-L27

Of course. Checking locally and will force-push if it works!
