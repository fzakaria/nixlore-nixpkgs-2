From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litestream: init at 0.3.5
Date: Wed, 16 Jun 2021 16:38:03 +0000
Message-ID: <127108.rc652861602@nixpkgs.nixlore.dev>
In-Reply-To: <127108.patch.dfef424337b1@nixpkgs.nixlore.dev>
References: <127108@nixpkgs.nixlore.dev> <127108.patch.dfef424337b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127108#discussion_r652861602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/litestream/default.nix b/pkgs/development/tools/database/litestream/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  vendorSha256 = "sha256-ScG8cukUuChOvN9r0HvVJsYnu1X9DSO7aD32iu55jIM=";
> +
> +  meta = with lib; {
> +    description = "Streaming replication for SQLite";
> +    license = licenses.asl20;
> +    homepage = "https://litestream.io/";
> +    maintainers = with maintainers; [ fbrs ];
> +    platforms = platforms.unix;

```suggestion
```
