From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.puffer: init at unstable-2021-05-21
Date: Sat, 03 Dec 2022 18:37:28 +0000
Message-ID: <164764.rc1038818262@nixpkgs.nixlore.dev>
In-Reply-To: <164764.rc1038752952@nixpkgs.nixlore.dev>
References: <164764@nixpkgs.nixlore.dev> <164764.rc1038752952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164764#discussion_r1038818262
X-GitHub-Login: urandom2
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

it looks like they have done a poor job of communicating this, but NixOS/rfcs#131 lays out where things are going. you will also notice the use of `hash` throughout the linked nixpkgs manual in other sections

as well, I listed this as a nit, since it does work, so you are welcome to ignore this suggestion.
