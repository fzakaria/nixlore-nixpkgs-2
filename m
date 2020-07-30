From: "koozz" <koozz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mgit: Init at 0.1.10
Date: Thu, 30 Jul 2020 06:52:18 +0000
Message-ID: <94173.rc462777509@nixpkgs.nixlore.dev>
In-Reply-To: <94173.rc462348957@nixpkgs.nixlore.dev>
References: <94173@nixpkgs.nixlore.dev> <94173.rc462348957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94173#discussion_r462777509
X-GitHub-Login: koozz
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

I'm sorry, I missed that. Just added a commit.
