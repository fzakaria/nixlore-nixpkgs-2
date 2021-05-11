From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Tue, 11 May 2021 19:25:52 +0000
Message-ID: <122608.rc630461192@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc630433101@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc630433101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r630461192
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/default.nix b/pkgs/build-support/flatten-references-graph/default.nix
> @@ -0,0 +1,29 @@
> +{
> +  bash,
> +  nix-gitignore,
> +  python39Packages,

python3 works, not sure why I went with 39 tbh
fixed in 9749846ede1c4eba2c404332a57837e8589bce2b
