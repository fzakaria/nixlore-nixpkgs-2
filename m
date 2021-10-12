From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steampipe: init at 0.8.5
Date: Tue, 12 Oct 2021 09:29:48 +0000
Message-ID: <141351.rc726937335@nixpkgs.nixlore.dev>
In-Reply-To: <141351.patch.7ee41e85e80f@nixpkgs.nixlore.dev>
References: <141351@nixpkgs.nixlore.dev> <141351.patch.7ee41e85e80f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141351#discussion_r726937335
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/steampipe/default.nix b/pkgs/tools/misc/steampipe/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "steampipe";
> +    rev = "v${version}";
> +    sha256 = "sha256-3vetSUJwCeaBzKj+635siskfcDPs/kkgCH954cg/REA=";
> +  };
> +
> +  vendorSha256 = "sha256-TGDFNHWWbEy1cD7b2yPqAN7rRrLvL0ZX/R3BWGRWjjw=";
> +
> +  doCheck = false;

It will be great to add a comment explaining the reason for doing this.
