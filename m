From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emscripten: 3.0.0 -> 3.1.12
Date: Mon, 30 May 2022 20:46:01 +0000
Message-ID: <175358.rc885071818@nixpkgs.nixlore.dev>
In-Reply-To: <175358.patch.92c30f257323@nixpkgs.nixlore.dev>
References: <175358@nixpkgs.nixlore.dev> <175358.patch.92c30f257323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175358#discussion_r885071818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filecheck/default.nix b/pkgs/development/python-modules/filecheck/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://pypi.org/project/filecheck/";
> +    license = licenses.asl20;
> +    description = "Python port of LLVM's FileCheck, flexible pattern matching file verifier";
> +    maintainers = with maintainers; [ yorickvp ];
> +  };
> +
> +}

```suggestion
  };
}
```
