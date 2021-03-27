From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rekor-cli, rekor-server: init at 0.1.1
Date: Sat, 27 Mar 2021 22:26:44 +0000
Message-ID: <117805.rc602799635@nixpkgs.nixlore.dev>
In-Reply-To: <117805.patch.8460e643b82e@nixpkgs.nixlore.dev>
References: <117805@nixpkgs.nixlore.dev> <117805.patch.8460e643b82e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117805#discussion_r602799635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rekor/default.nix b/pkgs/tools/security/rekor/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +        sha256 = "1hvkfvc747g5r4h8vb1d8ikqxmlyxsycnlh78agmmjpxlasspmbk";
> +      };
> +
> +      vendorSha256 = "0vdir9ia3hv27rkm6jnvhsfc3mxw36xfvwqnfd34rgzmzcfxlrbv";
> +
> +      inherit subPackages;
> +
> +      inherit postInstall;

```suggestion
      inherit subPackages postInstall;
```
