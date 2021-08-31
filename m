From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kakoune: 2020.09.01 -> 2021.08.28
Date: Tue, 31 Aug 2021 07:24:04 +0000
Message-ID: <136125.rc699054593@nixpkgs.nixlore.dev>
In-Reply-To: <136125.patch.56feed592e34@nixpkgs.nixlore.dev>
References: <136125@nixpkgs.nixlore.dev> <136125.patch.56feed592e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136125#discussion_r699054593
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
> @@ -1,25 +1,17 @@
> [...]
>    src = fetchFromGitHub {
>      repo = "kakoune";
>      owner = "mawww";
>      rev = "v${version}";
> -    sha256 = "091qzk0qs7hql0q51hix99srgma35mhdnjfd5ncfba1bmc1h8x5i";
> +    sha256 = "13kc68vkrzg89khir6ayyxgbnmz16dhippcnw09hhzxivf5ayzpy";
>    };
> -  nativeBuildInputs = [ pkg-config ];

pkg-config is also no longer required.
