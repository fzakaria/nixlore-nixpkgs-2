From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nar-serve: init at 0.3.0
Date: Mon, 17 Aug 2020 10:57:29 +0000
Message-ID: <95420.rc471401284@nixpkgs.nixlore.dev>
In-Reply-To: <95420.patch.d15ece8a7098@nixpkgs.nixlore.dev>
References: <95420@nixpkgs.nixlore.dev> <95420.patch.d15ece8a7098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95420#discussion_r471401284
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nar-serve.nix b/nixos/modules/services/networking/nar-serve.nix
> @@ -0,0 +1,57 @@
> [...]
> +        description = ''
> +          Binary cache URL to connect to.
> +
> +          nar-serve also compatible with nix remote url style, such as:
> +          - HttpBinaryCacheStore (http://, https://) for binary caches via HTTP or HTTPS
> +          - S3BinaryCacheStore (s3://) for binary caches stored in Amazon S3
> +          - LegacySSHStore (ssh://) for implement remote builds and nix-copy-closure
> +          - SSHStore (ssh-ng://) for arbitrary Nix operations on a remote machine via the same protocol used by nix-daemon

nar-serve doesn't support the ssh protocols
```suggestion
          - http://, https:// for binary caches via HTTP or HTTPS
          - s3:// for binary caches stored in Amazon S3
          - gs:// for binary caches stored in Google Cloud Storage
```
