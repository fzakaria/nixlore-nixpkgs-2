From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wdomirror: init at unstable-2021-01-08
Date: Sun, 25 Apr 2021 12:44:36 +0000
Message-ID: <114316.rc619810419@nixpkgs.nixlore.dev>
In-Reply-To: <114316.rc582599498@nixpkgs.nixlore.dev>
References: <114316@nixpkgs.nixlore.dev> <114316.rc582599498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114316#discussion_r619810419
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wdomirror/default.nix b/pkgs/tools/wayland/wdomirror/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "progandy";
> +    repo = "wdomirror";
> +    rev = "e4a4934e6f739909fbf346cbc001c72690b5c906";
> +    sha256 = "1fz0sajhdjqas3l6mpik8w1k15wbv65hgh9r9vdgfqvw5l6cx7jv";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkg-config wayland wayland-protocols ];

Yup, looks good to me: wayland-scanner is in wayland-protocols
