From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terramate: init at 0.3.0
Date: Tue, 20 Jun 2023 02:23:46 +0000
Message-ID: <238383.rc1234663787@nixpkgs.nixlore.dev>
In-Reply-To: <238383.patch.6cc5c4f04eae@nixpkgs.nixlore.dev>
References: <238383@nixpkgs.nixlore.dev> <238383.patch.6cc5c4f04eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238383#discussion_r1234663787
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/terramate/default.nix b/pkgs/development/tools/misc/terramate/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "terramate";
> +    rev = "v${version}";
> +    hash = "sha256-/e3NbUhHQlREjb3YYSfrPq/GE+BfFI3mUO4eRE4mk9U=";
> +  };
> +
> +  vendorHash = "sha256-bja4v48BSPZC/vJVps2LKq90fReYpMY/yKTThsQQCHE=";
> +
> +  nativeBuildInputs = [ git ];

What's git for?
