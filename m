From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heisenbridge: init at unstable-2021-05-23
Date: Thu, 20 May 2021 23:48:44 +0000
Message-ID: <123846.rc636545364@nixpkgs.nixlore.dev>
In-Reply-To: <123846.patch.b37098fc0c8c@nixpkgs.nixlore.dev>
References: <123846@nixpkgs.nixlore.dev> <123846.patch.b37098fc0c8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123846#discussion_r636545364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/heisenbridge/default.nix b/pkgs/servers/heisenbridge/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    irc
> +    pyyaml
> +  ];
> +
> +  checkInputs = [ python3Packages.pytest ];
> +  checkPhase = ''
> +    pytest
> +  '';

```suggestion
  checkInputs = [ python3Packages.pytestCheckHook ];
```
