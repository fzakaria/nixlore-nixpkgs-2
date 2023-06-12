From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: init at 1.22.0
Date: Mon, 12 Jun 2023 11:58:31 +0000
Message-ID: <236839.rc1226547604@nixpkgs.nixlore.dev>
In-Reply-To: <236839.patch.81b627fc5b71@nixpkgs.nixlore.dev>
References: <236839@nixpkgs.nixlore.dev> <236839.patch.81b627fc5b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236839#discussion_r1226547604
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --bash <($out/bin/deck completion bash) \
> +      --fish <($out/bin/deck completion fish) \
> +      --zsh <($out/bin/deck completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "decK: Configuration management and drift detection for Kong.";

```suggestion
    description = "A configuration management and drift detection tool for Kong";
```
