From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] auditwheel: init at 4.0.0
Date: Tue, 11 May 2021 17:47:18 +0000
Message-ID: <122607.rc630398537@nixpkgs.nixlore.dev>
In-Reply-To: <122607.patch.40f4afaf3fdd@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev> <122607.patch.40f4afaf3fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607#discussion_r630398537
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/auditwheel/default.nix b/pkgs/development/python-modules/auditwheel/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  # integration tests require docker and networking
> +  checkPhase = "pytest --ignore=tests/integration";
> +
> +  meta = with lib; {
> +    description = "Cross-distribution Linux wheels";
> +    homepage = https://github.com/pypa/auditwheel;

No longer allowed to do without quotes.

```suggestion
    homepage = "https://github.com/pypa/auditwheel";
```
