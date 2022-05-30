From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datalad: init at 0.16.5
Date: Mon, 30 May 2022 21:03:16 +0000
Message-ID: <171302.rc885076968@nixpkgs.nixlore.dev>
In-Reply-To: <171302.patch.6c425b1778c2@nixpkgs.nixlore.dev>
References: <171302@nixpkgs.nixlore.dev> <171302.patch.6c425b1778c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171302#discussion_r885076968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/datalad/default.nix b/pkgs/applications/version-management/datalad/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      duecredit
> +    ] ++ lib.optional stdenv.hostPlatform.isWindows [ colorama ]
> +    ++ lib.optional (python3.pythonAtLeast "3.8") [ distro ]
> +    ++ lib.optional (python3.pythonOlder "3.10") [ importlib-metadata ];
> +
> +  meta = with lib; {
> +    description =
> +      "Keep code, data, containers under control with git and git-annex";

```suggestion
    description = "Keep code, data, containers under control with git and git-annex";
```
