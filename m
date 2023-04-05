From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-archive-all: init at 1.23.1
Date: Wed, 05 Apr 2023 23:21:25 +0000
Message-ID: <222510.rc1159118205@nixpkgs.nixlore.dev>
In-Reply-To: <222510.patch.148fb1c770f7@nixpkgs.nixlore.dev>
References: <222510@nixpkgs.nixlore.dev> <222510.patch.148fb1c770f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222510#discussion_r1159118205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-archive-all/default.nix b/pkgs/applications/version-management/git-archive-all/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Kentzo";
> +    repo = "git-archive-all";
> +    rev = version;
> +    hash = "sha256-fIPjggOx+CEorj1bazz8s81ZdppkTL0OlA5tRqCYZyc=";
> +  };
> +
> +  # * Don't use old dependencies

```suggestion
  # * Don't use pinned dependencies
```
