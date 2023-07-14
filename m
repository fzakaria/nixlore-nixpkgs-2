From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boa: init at 0.17
Date: Fri, 14 Jul 2023 07:08:08 +0000
Message-ID: <242457.rc1263381542@nixpkgs.nixlore.dev>
In-Reply-To: <242457.patch.9bf5aa4eb713@nixpkgs.nixlore.dev>
References: <242457@nixpkgs.nixlore.dev> <242457.patch.9bf5aa4eb713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242457#discussion_r1263381542
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/boa/default.nix b/pkgs/development/web/boa/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    description = "An embeddable and experimental Javascript engine written in Rust";
> +    homepage = "https://github.com/boa-dev/boa";
> +    changelog = "https://github.com/boa-dev/boa/blob/${src.rev}/CHANGELOG.md";
> +    license = with licenses; [
> +      mit
> +      # or
> +      unlicense
> +    ];

```suggestion
    license = with licenses; [ mit /* or */ unlicense ]
```
