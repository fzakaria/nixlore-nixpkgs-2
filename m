From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blocky: init at 0.17
Date: Tue, 25 Jan 2022 08:14:38 +0000
Message-ID: <156655.rc791454400@nixpkgs.nixlore.dev>
In-Reply-To: <156655.patch.85b23d7198ab@nixpkgs.nixlore.dev>
References: <156655@nixpkgs.nixlore.dev> <156655.patch.85b23d7198ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156655#discussion_r791454400
X-GitHub-Login: jonringer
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

```suggestion
  vendorSha256 = "sha256-+mpNPDejK9Trhw41SUXJPL/OX5wQR0QfA2+BXSlE0Jk=";
```

```
error: hash mismatch in fixed-output derivation '/nix/store/xda02qhz81arrh24hv2y1fs56nma73wd-blocky-0.17-go-modules.drv':
         specified: sha256-my+yxDgKxoQvNhQ13T5m9pCWAIOUkdQixvKEZIaCMo0=
            got:    sha256-+mpNPDejK9Trhw41SUXJPL/OX5wQR0QfA2+BXSlE0Jk=
