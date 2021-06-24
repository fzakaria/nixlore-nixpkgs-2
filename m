From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2021-06-07 -> 2021-06-21 and fix the extension
Date: Thu, 24 Jun 2021 08:48:46 +0000
Message-ID: <127708.rc657754416@nixpkgs.nixlore.dev>
In-Reply-To: <127708.patch.2beb0f7b0673@nixpkgs.nixlore.dev>
References: <127708@nixpkgs.nixlore.dev> <127708.patch.2beb0f7b0673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127708#discussion_r657754416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -1,21 +1,27 @@
> [...]
>      repo = "rust-analyzer";
>      rev = version;
> -    sha256 = "sha256-f8jdBL42+bU8KKchkW4fF6+kDBjgpoOZyP5yOYsebBk=";
> +    sha256 = "sha256-nL5lSvxpOS+fw4iH/Gnl/DI86T9tUtguOy+wLGRkoeY=";
>    };
>  
> +  patches = [
> +    # We have rustc 1.52.1 in nixpkgs.

Can be removed with https://github.com/NixOS/nixpkgs/commit/37ac6d6e760d60d3a99eff4637398c407c68cfe8
