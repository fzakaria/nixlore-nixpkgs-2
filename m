From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] golangci-lint-langserver: init at 0.0.6
Date: Wed, 15 Jun 2022 00:56:58 +0000
Message-ID: <177692.rc897432919@nixpkgs.nixlore.dev>
In-Reply-To: <177692.patch.2a06684b9f77@nixpkgs.nixlore.dev>
References: <177692@nixpkgs.nixlore.dev> <177692.patch.2a06684b9f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177692#discussion_r897432919
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/golangci-lint-langserver/default.nix b/pkgs/development/tools/golangci-lint-langserver/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-tAcl6P+cgqFX1eMYdS8vnfdNyb+1QNWwWdJsQU6Fpgg=";
> +
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "golangci-lint language server";

```suggestion
    description = "Language server for golangci-lint";
```

Description should start with capital letter.
