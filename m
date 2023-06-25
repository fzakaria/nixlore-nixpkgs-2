From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-player: init at 0.2.0-alpha.13
Date: Sun, 25 Jun 2023 13:59:46 +0000
Message-ID: <239692.rc1241196052@nixpkgs.nixlore.dev>
In-Reply-To: <239692.patch.f231addd2c0e@nixpkgs.nixlore.dev>
References: <239692@nixpkgs.nixlore.dev> <239692.patch.f231addd2c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239692#discussion_r1241196052
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/music-player/default.nix b/pkgs/applications/audio/music-player/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "music-player";
> +  version = "0.2.0-alpha.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "tsirysndr";
> +    repo = pname;

```suggestion
    repo = "music-player";
```
