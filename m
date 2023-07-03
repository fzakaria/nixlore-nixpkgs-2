From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubpm: init at 1.7.3
Date: Mon, 03 Jul 2023 18:53:40 +0000
Message-ID: <224593.rc1251197402@nixpkgs.nixlore.dev>
In-Reply-To: <224593.patch.bb190d135963@nixpkgs.nixlore.dev>
References: <224593@nixpkgs.nixlore.dev> <224593.patch.bb190d135963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224593#discussion_r1251197402
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ubpm/default.nix b/pkgs/applications/misc/ubpm/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "ubpm";
> +  version = "1.7.3";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "LazyT";
> +    repo = pname;

```suggestion
    repo = "ubpm";
```

See https://github.com/nix-community/nixpkgs-lint/issues/21#issuecomment-1618243610
