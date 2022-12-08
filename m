From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waynergy: init at 0.0.13
Date: Thu, 08 Dec 2022 22:23:45 +0000
Message-ID: <196478.rc1043880198@nixpkgs.nixlore.dev>
In-Reply-To: <196478.rc998157362@nixpkgs.nixlore.dev>
References: <196478@nixpkgs.nixlore.dev> <196478.rc998157362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196478#discussion_r1043880198
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/waynergy/default.nix b/pkgs/tools/wayland/waynergy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "waynergy";
> +  version = "0.0.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "r-c-f";
> +    repo = "waynergy";
> +    rev = "refs/tags/v${version}";

refs/tags was correct too fyi
