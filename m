From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill: init at 0.2.1
Date: Sun, 11 Jul 2021 20:41:27 +0000
Message-ID: <129881.rc667532896@nixpkgs.nixlore.dev>
In-Reply-To: <129881.patch.6ca65a0946d9@nixpkgs.nixlore.dev>
References: <129881@nixpkgs.nixlore.dev> <129881.patch.6ca65a0946d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129881#discussion_r667532896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/quill/default.nix b/pkgs/tools/security/quill/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeBuildInputs = [ which pkg-config protobuf ];
> +  buildInputs = [ openssl ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/dfinity/quill";
> +    changelog = "https://github.com/dfinity/quill/releases/tag/v${version}";
> +    description = "Minimalistic ledger and governance toolkit for cold wallets on the Internet Computer.";
> +    license = "Apache-2.0";

```suggestion
    license = licenses.asl20;
```
