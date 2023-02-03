From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Peertube: add aarch64-linux support
Date: Fri, 03 Feb 2023 10:28:46 +0000
Message-ID: <207982.rc1095644685@nixpkgs.nixlore.dev>
In-Reply-To: <207982.rc1092006300@nixpkgs.nixlore.dev>
References: <207982@nixpkgs.nixlore.dev> <207982.rc1092006300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207982#discussion_r1095644685
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -2,14 +2,21 @@
> [...]
> +      "arch" = "linux-x64";
> +      "hash" = "sha256-I1ceMi7h6flvKBmMIU1qjAU1S6z5MzguHDul3g1zMKw=";
> +    };
> +    "aarch64-linux" = {
> +      arch = "linux-arm64";
> +      hash = "sha256-q8BR7kILYV8i8ozDkpcuKarf4s1TgRqOrUeLqjdWEQ0=";
> +    };
> +  };

I don't understand, do you expect arch = "aarch64-linux"? The string for "arch" is only used as part of the URL for bcrypt_lib below.
