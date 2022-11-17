From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asmjit: init at unstable-2022-11-10
Date: Thu, 17 Nov 2022 11:19:00 +0000
Message-ID: <201613.rc1025061988@nixpkgs.nixlore.dev>
In-Reply-To: <201613.patch.bb4677b80c5c@nixpkgs.nixlore.dev>
References: <201613@nixpkgs.nixlore.dev> <201613.patch.bb4677b80c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201613#discussion_r1025061988
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/asmjit/default.nix b/pkgs/development/libraries/asmjit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = with lib; {
> +    description = "Machine code generation for C++ ";

```suggestion
    description = "Machine code generation for C++";
```
