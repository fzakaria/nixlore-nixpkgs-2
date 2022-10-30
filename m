From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iroh: init at 0.1.0
Date: Sun, 30 Oct 2022 19:30:01 +0000
Message-ID: <198678.rc1008915008@nixpkgs.nixlore.dev>
In-Reply-To: <198678.patch.00c21a7528b2@nixpkgs.nixlore.dev>
References: <198678@nixpkgs.nixlore.dev> <198678.patch.00c21a7528b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198678#discussion_r1008915008
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  '';
> +
> +  checkFlags = [
> +    "--skip=node::tests::test_fetch_providers_grpc_dht"
> +    "--skip=node::tests::test_fetch_providers_mem_dht"
> +    "--skip=node::tests::test_fetch_providers_uds_dht"
> +    "--skip=resolver::tests::test_resolve_dnslink"
> +    "--skip=resolver::tests::test_resolve_txt_record"

```suggestion
    "--skip=resolver::tests::test_resolve_"
```
