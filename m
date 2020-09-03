From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreplay: init at 1.1.0
Date: Thu, 03 Sep 2020 00:31:08 +0000
Message-ID: <96728.rc482616488@nixpkgs.nixlore.dev>
In-Reply-To: <96728.patch.2cdb503d8134@nixpkgs.nixlore.dev>
References: <96728@nixpkgs.nixlore.dev> <96728.patch.2cdb503d8134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96728#discussion_r482616488
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/goreplay/default.nix b/pkgs/tools/networking/goreplay/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildGoPackage rec {
> +  pname = "goreplay";
> +  version = "1.1.0";
> +  rev = "v${version}";
> +
> +  goPackagePath = "github.com/buger/goreplay";
> +
> +  src = fetchgit {

Please use `FetchFromGithub`.
