From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Sun, 13 Nov 2022 22:33:21 +0000
Message-ID: <193682.rc1020975315@nixpkgs.nixlore.dev>
In-Reply-To: <193682.patch.b918af263b69@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.patch.b918af263b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1020975315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "artempyanykh";
> +    repo = "marksman";
> +    rev = version;
> +    sha256 = "sha256-Ko/dHV0mxRYukr9vdQD7HSDOYdqfc/DcuU8XPCYkSWA=";
> +  };
> +
> +  patches = [ ./patches/0001-revert-embed-git-commit-into-the-version.patch ];

```suggestion
  patches = [ ./0001-revert-embed-git-commit-into-the-version.patch ];
```
