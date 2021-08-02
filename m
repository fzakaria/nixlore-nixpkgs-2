From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-webpush: init at 0.1.3
Date: Mon, 02 Aug 2021 11:08:24 +0000
Message-ID: <132404.rc680880717@nixpkgs.nixlore.dev>
In-Reply-To: <132404.patch.452584f9a30b@nixpkgs.nixlore.dev>
References: <132404@nixpkgs.nixlore.dev> <132404.patch.452584f9a30b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132404#discussion_r680880717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-webpush/default.nix b/pkgs/tools/misc/ntfy-webpush/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    pywebpush
> +    py-vapid
> +  ];
> +
> +  # no tests, just a script
> +  doChecks = false;

```suggestion
  doCheck = false;
```
