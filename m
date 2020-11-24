From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vyper: init at 0.2.8
Date: Tue, 24 Nov 2020 14:27:22 +0000
Message-ID: <104758.rc529585561@nixpkgs.nixlore.dev>
In-Reply-To: <104758.patch.86df2a78a34d@nixpkgs.nixlore.dev>
References: <104758@nixpkgs.nixlore.dev> <104758.patch.86df2a78a34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104758#discussion_r529585561
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  checkInputs = with python3Packages; [ hypothesis pytestCheckHook ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Pythonic Smart Contract Language for the EVM";
> +    homepage = "https://github.com/vyperlang/vyper";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ siraben ];
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = platforms.unix;
```
