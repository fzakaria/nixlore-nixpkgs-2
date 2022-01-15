From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsync: init at 1.24.0
Date: Sat, 15 Jan 2022 18:01:58 +0000
Message-ID: <155042.rc785337743@nixpkgs.nixlore.dev>
In-Reply-To: <155042.patch.510773323bcc@nixpkgs.nixlore.dev>
References: <155042@nixpkgs.nixlore.dev> <155042.patch.510773323bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155042#discussion_r785337743
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nsync/default.nix b/pkgs/development/libraries/nsync/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    homepage = "https://github.com/google/nsync";
> +    description = "C library that exports various synchronization primitives";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.puffnfresh ];

```suggestion
    maintainers = with lib.maintainers; [ puffnfresh ];
```
