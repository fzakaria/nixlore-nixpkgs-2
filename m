From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zydis: init at 3.1.0
Date: Sun, 24 Jan 2021 00:54:08 +0000
Message-ID: <110642.rc563219290@nixpkgs.nixlore.dev>
In-Reply-To: <110642.patch.ed4a34a945ba@nixpkgs.nixlore.dev>
References: <110642@nixpkgs.nixlore.dev> <110642.patch.ed4a34a945ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110642#discussion_r563219290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zydis/default.nix b/pkgs/development/libraries/zydis/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "Fast and lightweight x86/x86-64 disassembler library";
> +    license = licenses.mit;
> +    maintainers = [ stdenv.lib.maintainers.jbcrail ];

```suggestion
    maintainers = [ maintainers.jbcrail ];
```
