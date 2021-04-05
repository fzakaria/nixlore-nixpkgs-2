From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netease-music-tui: 0.1.2 -> 0.1.3
Date: Mon, 05 Apr 2021 04:21:51 +0000
Message-ID: <118293.rc606911369@nixpkgs.nixlore.dev>
In-Reply-To: <118293.patch.09c4118ffab3@nixpkgs.nixlore.dev>
References: <118293@nixpkgs.nixlore.dev> <118293.patch.09c4118ffab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118293#discussion_r606911369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-music-tui/default.nix b/pkgs/applications/audio/netease-music-tui/default.nix
> @@ -2,21 +2,21 @@
> [...]
>    pname = "netease-music-tui";
> -  version = "v0.1.2";
> +  version = "v0.1.3";
>  
>    src = fetchFromGitHub {
>      owner = "betta-cyber";
>      repo = "netease-music-tui";
>      rev = version;

```suggestion
    rev = "v${version}";
```
