From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Peertube: add aarch64-linux support
Date: Tue, 31 Jan 2023 14:24:30 +0000
Message-ID: <207982.rc1092006300@nixpkgs.nixlore.dev>
In-Reply-To: <207982.patch.8e4da6fef3db@nixpkgs.nixlore.dev>
References: <207982@nixpkgs.nixlore.dev> <207982.patch.8e4da6fef3db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207982#discussion_r1092006300
X-GitHub-Login: SuperSandro2000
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

Missing or unsupported system
