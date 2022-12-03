From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.puffer: init at unstable-2021-05-21
Date: Sat, 03 Dec 2022 15:48:47 +0000
Message-ID: <164764.rc1038801356@nixpkgs.nixlore.dev>
In-Reply-To: <164764.rc1038752952@nixpkgs.nixlore.dev>
References: <164764@nixpkgs.nixlore.dev> <164764.rc1038752952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164764#discussion_r1038801356
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/puffer.nix b/pkgs/shells/fish/plugins/puffer.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "puffer";
> +  version = "unstable-2021-05-21";
> +
> +  src = fetchFromGitHub {
> +    owner = "nickeb96";
> +    repo = "puffer-fish";
> +    rev = "df333fff5130ef8bf153c9bafbf0661534f81d9c";
> +    sha256 = "sha256-VtFrRzI476Hkutwwgkkc9hoiCma6Xyknm7xHeghrLxo=";

why?
from the [Nixpkgs Manual](https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub):
> Finally, sha256 corresponds to the hash of the extracted directory. Again, other hash algorithms are also available, but sha256 is currently preferred.
