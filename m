From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outputcheck: init at 0.4.2
Date: Tue, 19 Sep 2023 14:10:35 +0000
Message-ID: <255738.rc1330199666@nixpkgs.nixlore.dev>
In-Reply-To: <255738.patch.44f22143b7cb@nixpkgs.nixlore.dev>
References: <255738@nixpkgs.nixlore.dev> <255738.patch.44f22143b7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255738#discussion_r1330199666
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outputcheck/package.nix b/pkgs/by-name/ou/outputcheck/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  pythonImportsCheck = [ "OutputCheck" ];
> +
> +  meta = with lib; {
> +    description = "A tool for checking tool output inspired by LLVM's FileCheck";
> +    homepage = "https://github.com/stp/OutputCheck";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ fsagbuya ];

```suggestion
    maintainers = with maintainers; [ fsagbuya ];
    mainProgram = "OutputCheck";
```
nit: I forgot it.
