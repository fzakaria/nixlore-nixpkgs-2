From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloat: init at unstable-2022-03-31
Date: Sun, 06 Mar 2022 10:40:38 +0000
Message-ID: <162082.rc820214414@nixpkgs.nixlore.dev>
In-Reply-To: <162082.rc820150480@nixpkgs.nixlore.dev>
References: <162082@nixpkgs.nixlore.dev> <162082.rc820150480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162082#discussion_r820214414
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bloat/default.nix b/pkgs/servers/bloat/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "git://git.freesoftwareextremist.com/bloat";
> +    rev = "c390a0c32720f6afe852bc7a3a3f64c3afe9e401";
> +    sha256 = "sha256-SeIpm2zDnjllnsr+It5rIem+WNKRoJH1WqJuEL2hkRo=";
> +  };
> +
> +  vendorSha256 = null;

https://nixos.org/manual/nixpkgs/stable/index.html#ssec-language-go

> vendorSha256 can also take null as an input. When null is used as a value, rather than fetching the dependencies and vendoring them, we use the vendoring included within the source repo
