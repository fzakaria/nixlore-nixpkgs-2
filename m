From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comma: 1.1.0 -> 1.2.3
Date: Tue, 19 Apr 2022 01:48:44 +0000
Message-ID: <169238.rc852528909@nixpkgs.nixlore.dev>
In-Reply-To: <169238.patch.f0c565c12781@nixpkgs.nixlore.dev>
References: <169238@nixpkgs.nixlore.dev> <169238.patch.f0c565c12781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169238#discussion_r852528909
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/comma/default.nix b/pkgs/tools/package-management/comma/default.nix
> @@ -1,55 +1,43 @@
> [...]
> +
>    meta = with lib; {
>      homepage = "https://github.com/nix-community/comma";
> -    description = "Run software without installing it";
> +    description = "Runs programs without installing them";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ Enzime ];
> +    maintainers = with maintainers; [ Enzime Artturin ];

```suggestion
    maintainers = with maintainers; [ Enzime artturin ];
```
