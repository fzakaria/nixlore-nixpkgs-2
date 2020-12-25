From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netease-music-tui: init at v0.1.2
Date: Fri, 25 Dec 2020 17:16:15 +0000
Message-ID: <107560.rc548894372@nixpkgs.nixlore.dev>
In-Reply-To: <107560.patch.d6acc7ffc500@nixpkgs.nixlore.dev>
References: <107560@nixpkgs.nixlore.dev> <107560.patch.d6acc7ffc500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107560#discussion_r548894372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-music-tui/default.nix b/pkgs/applications/audio/netease-music-tui/default.nix
> @@ -0,0 +1,29 @@
> +{ fetchFromGitHub, rustPlatform, lib, alsaLib, pkg-config, openssl }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "netease-music-tui-${version}";

```suggestion
  pname = "netease-music-tui";
```
