From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-lint-js: init at 2.1.9
Date: Tue, 15 Feb 2022 09:38:58 +0000
Message-ID: <160081.rc806633622@nixpkgs.nixlore.dev>
In-Reply-To: <160081.patch.fe1bcec6028e@nixpkgs.nixlore.dev>
References: <160081@nixpkgs.nixlore.dev> <160081.patch.fe1bcec6028e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160081#discussion_r806633622
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/quick-lint-js/default.nix b/pkgs/development/tools/quick-lint-js/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs = [ cmake ninja ];
> +  cmakeBuildType = "Release";
> +  doCheck = true;
> +  dontFixCmake = false;
> +
> +  meta = with lib; {
> +    description = "Fast linters Runner for Go";
> +    homepage = "https://golangci-lint.run/";

Must fix: The description and homepage are wrong.
```suggestion
    description = "Find bugs in JavaScript programs";
    homepage = "https://quick-lint-js.com/";
```
