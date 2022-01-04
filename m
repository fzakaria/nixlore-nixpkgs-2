From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty-themes: init at unstable-2022-01-01
Date: Tue, 04 Jan 2022 19:43:33 +0000
Message-ID: <153505.rc778343243@nixpkgs.nixlore.dev>
In-Reply-To: <153505.r843929909@nixpkgs.nixlore.dev>
References: <153505@nixpkgs.nixlore.dev> <153505.r843929909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153505#discussion_r778343243
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty-themes/default.nix b/pkgs/applications/terminal-emulators/kitty-themes/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "kitty-themes";
> +  version = "2021-01-04";
> +
> +  src = fetchFromGitHub {
> +    owner = "kovidgoyal";
> +    repo = pname;
> +    rev = "fca3335489bdbab4cce150cb440d3559ff5400e2";

Why are you using such an old commit? https://github.com/kovidgoyal/kitty-themes/commit/fca3335489bdbab4cce150cb440d3559ff5400e2 is from 2019. Use the latest one instead, which is https://github.com/kovidgoyal/kitty-themes/commit/76e0c1151ea2d48a6c9c3842095c9781051e5b88.
