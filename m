From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkplaces: init at unstable-2022-05-10
Date: Mon, 15 Aug 2022 12:04:08 +0000
Message-ID: <176955.rc945660029@nixpkgs.nixlore.dev>
In-Reply-To: <176955.patch.7b25ce4f793a@nixpkgs.nixlore.dev>
References: <176955@nixpkgs.nixlore.dev> <176955.patch.7b25ce4f793a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176955#discussion_r945660029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/darkplaces/default.nix b/pkgs/games/darkplaces/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, libjpeg
> +, SDL2
> +, libvorbis
> +}:
> +stdenv.mkDerivation rec {
> +  name = "darkplaces";
> +  version = "unstable-2022-05-10";
> +  src = fetchFromGitHub {

```suggestion
  version = "unstable-2022-05-10";

  src = fetchFromGitHub {
```
