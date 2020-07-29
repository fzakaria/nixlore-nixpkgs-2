From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mgit: Init at 0.1.10
Date: Wed, 29 Jul 2020 14:35:55 +0000
Message-ID: <94173.rc462348957@nixpkgs.nixlore.dev>
In-Reply-To: <94173.patch.4f8dc9d948df@nixpkgs.nixlore.dev>
References: <94173@nixpkgs.nixlore.dev> <94173.patch.4f8dc9d948df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94173#discussion_r462348957
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/mgit/default.nix b/pkgs/development/tools/misc/mgit/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  cargoSha256 = "1a0sznzn1vmavs4l3wmpx3qjh98sknz3fjybsmicch25z3j75iyi";
> +
> +  meta = with stdenv.lib; {
> +    description = "A utility that performs git actions on multiple directories within the current tree";
> +    homepage = "https://github.com/koozz/mgit";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ koozz ];

You should add yourself to maintainer-list.nix.
