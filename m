From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] httpx: init at 0.43.3
Date: Sun, 24 Sep 2023 23:14:47 +0000
Message-ID: <257088.rc1335259795@nixpkgs.nixlore.dev>
In-Reply-To: <257088.rc1335176869@nixpkgs.nixlore.dev>
References: <257088@nixpkgs.nixlore.dev> <257088.rc1335176869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257088#discussion_r1335259795
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svchttpx/package.nix b/pkgs/by-name/sv/svchttpx/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +in
> +mavenJdk17.buildMavenPackage rec {
> +  pname = "svchttpx";
> +  version = "8e4e52708d96282b42aed6f0381000476a5486d4";
> +
> +  src = fetchFromGitHub {
> +    owner = "ghostbuster91";

Why do you have to do this it's not clear?

You can also patch the source via Nix without pulling from a fork which is pretty common in Nix since a lot of software needs to be modified to work in nixpkgs.
