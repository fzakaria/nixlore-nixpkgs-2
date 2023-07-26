From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexo: init at 7.0.0-rc1
Date: Wed, 26 Jul 2023 08:43:37 +0000
Message-ID: <224989.rc1274586297@nixpkgs.nixlore.dev>
In-Reply-To: <224989.patch.13444c3a2d72@nixpkgs.nixlore.dev>
References: <224989@nixpkgs.nixlore.dev> <224989.patch.13444c3a2d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224989#discussion_r1274586297
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hexo/default.nix b/pkgs/applications/misc/hexo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "hexo";
> +  version = "7.0.0-rc1";
> +
> +  src = fetchFromGitHub {
> +    owner = "hexojs";
> +    repo = pname;

```suggestion
    repo = "hexo";
```
