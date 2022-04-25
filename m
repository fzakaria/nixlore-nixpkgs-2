From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaytools: 0.1.0 -> 0.1.1
Date: Mon, 25 Apr 2022 17:16:52 +0000
Message-ID: <170293.rc857855495@nixpkgs.nixlore.dev>
In-Reply-To: <170293.patch.c6ecf3733804@nixpkgs.nixlore.dev>
References: <170293@nixpkgs.nixlore.dev> <170293.patch.c6ecf3733804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170293#discussion_r857855495
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swaytools/default.nix b/pkgs/tools/wayland/swaytools/default.nix
> @@ -1,18 +1,18 @@
> [...]
> -  src = python3Packages.fetchPypi {
> -    inherit pname version;
> -    sha256 = "1eb89259cbe027a0fa6bfc06ecf94e89b15e6f7b4965104e5b661c916ce7408c";
> +  src = fetchFromGitHub {
> +    owner = "tmccombs";
> +    repo = "swaytools";
> +    rev = version;
> +    sha256 = "sha256-6Ec7MPqBia0PW+pBTAItLusWMg1wlFfEaxoh20/2uHg=";

I changed this because the update is not available on PyPi yet.
