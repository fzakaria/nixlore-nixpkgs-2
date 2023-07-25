From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixci: init at 0.1.3
Date: Tue, 25 Jul 2023 15:15:47 +0000
Message-ID: <244487.rc1273710589@nixpkgs.nixlore.dev>
In-Reply-To: <244487.patch.5950a71f6230@nixpkgs.nixlore.dev>
References: <244487@nixpkgs.nixlore.dev> <244487.patch.5950a71f6230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244487#discussion_r1273710589
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixci/default.nix b/pkgs/tools/nix/nixci/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  src = fetchCrate {
> +    inherit version;
> +    pname = "nixci";
> +    hash = "sha256-sM/1G1mf+msWbG4CX/pZNt4FmSKR2hWXdcq5h7W1AM0=";
> +  };
> +
> +  cargoSha256 = "sha256-PKBNQKuWV4PE7iSKr+LugayroFjDBT4/vyyjJiw/E+I=";

Is it possible to use `cargoHash` instead ?

```suggestion
  cargoHash = "sha256-PKBNQKuWV4PE7iSKr+LugayroFjDBT4/vyyjJiw/E+I=";
```
