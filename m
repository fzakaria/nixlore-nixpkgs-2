From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloneit: init at 0.1.0
Date: Thu, 03 Nov 2022 22:01:10 +0000
Message-ID: <199374.rc1013435694@nixpkgs.nixlore.dev>
In-Reply-To: <199374.patch.165f4bfd9b63@nixpkgs.nixlore.dev>
References: <199374@nixpkgs.nixlore.dev> <199374.patch.165f4bfd9b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199374#discussion_r1013435694
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cloneit/default.nix b/pkgs/tools/misc/cloneit/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [pkg-config];
> +
> +  buildInputs = [openssl];
> +  meta = with lib; {
> +    description = "A cli tool to download specific GitHub directories or files ";
> +    homepage = "https://github.com/alok8bb/cloneit";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [sioodmy];

```suggestion
    maintainers = with maintainers; [ sioodmy ];
```
