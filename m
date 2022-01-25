From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blocky: init at 0.17
Date: Tue, 25 Jan 2022 14:25:41 +0000
Message-ID: <156655.rc791765064@nixpkgs.nixlore.dev>
In-Reply-To: <156655.rc791454400@nixpkgs.nixlore.dev>
References: <156655@nixpkgs.nixlore.dev> <156655.rc791454400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156655#discussion_r791765064
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/blocky/default.nix b/pkgs/applications/networking/blocky/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    sha256 = "sha256-vG6QAI8gBI2nLRQ0nOFWQHihyzgmJu69rgkWlg3iW3E=";
> +  };
> +
> +  # needs network connection and fails at
> +  # https://github.com/0xERR0R/blocky/blob/development/resolver/upstream_resolver_test.go
> +  doCheck = false;
> +
> +  vendorSha256 = "sha256-my+yxDgKxoQvNhQ13T5m9pCWAIOUkdQixvKEZIaCMo0=";

Thanks!
