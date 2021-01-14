From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cert-chain-resolver: init at 1.0.1
Date: Thu, 14 Jan 2021 09:48:52 +0000
Message-ID: <109351.rc557267964@nixpkgs.nixlore.dev>
In-Reply-To: <109351.patch.1560f964a969@nixpkgs.nixlore.dev>
References: <109351@nixpkgs.nixlore.dev> <109351.patch.1560f964a969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109351#discussion_r557267964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cert-chain-resolver/default.nix b/pkgs/development/python-modules/cert-chain-resolver/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "test_cert_returns_completed_chain"
> +    "test_display_flag_is_properly_formatted"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rkoopmans/python-certificate-chain-resolver";
> +    description = "Resolve / obtain the certificate intermediates of a x509 certificate";
> +    platforms = platforms.all;

```suggestion
```

set by buildPythonPackage
