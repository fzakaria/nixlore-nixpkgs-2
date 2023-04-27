From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memos: init at 0.12.2
Date: Thu, 27 Apr 2023 17:09:38 +0000
Message-ID: <224355.rc1179468937@nixpkgs.nixlore.dev>
In-Reply-To: <224355.patch.3b19da79beb5@nixpkgs.nixlore.dev>
References: <224355@nixpkgs.nixlore.dev> <224355.patch.3b19da79beb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224355#discussion_r1179468937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/memos/default.nix b/pkgs/servers/memos/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +let
> +  version = "0.12.2";
> +  src = fetchFromGitHub {
> +    owner = "usememos";
> +    repo = "memos";
> +    rev = "v${version}";
> +    fetchSubmodules = true;

```suggestion
```
the repo has no git submodules
