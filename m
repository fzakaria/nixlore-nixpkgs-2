From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 17:15:31 +0000
Message-ID: <123287.rc642104178@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.97f534609018@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.97f534609018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642104178
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/pipeworld/default.nix b/pkgs/applications/window-managers/pipeworld/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  gitCommit = "c26df9ca0225ce2fd4f89e7ec59d4ab1f94a4c2e";
> +
> +  src = fetchFromGitHub {
> +    owner = "letoram";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-RkDAbM1q4o61RGPLPLXHLvbvClp+bfjodlWgUGoODzA=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "letoram";
    repo = pname;
    rev = "c26df9ca0225ce2fd4f89e7ec59d4ab1f94a4c2e";
    sha256 = "sha256-RkDAbM1q4o61RGPLPLXHLvbvClp+bfjodlWgUGoODzA=";
  };
```
