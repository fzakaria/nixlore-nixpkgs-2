From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fabla: init at 1.3.2
Date: Sun, 19 Sep 2021 09:54:36 +0000
Message-ID: <138505.rc711717609@nixpkgs.nixlore.dev>
In-Reply-To: <138505.patch.0d9d5d50dd82@nixpkgs.nixlore.dev>
References: <138505@nixpkgs.nixlore.dev> <138505.patch.0d9d5d50dd82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138505#discussion_r711717609
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fabla/default.nix b/pkgs/applications/audio/fabla/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "fabla";
> +  version = "1.3.2";
> +
> +  src = fetchTarball {
> +    url = "https://github.com/openAVproductions/openAV-Fabla/tarball/master";
> +    sha256 = "1f6sh7y855xvhcnc9r73pdxnldwcs6f9ssvbypkwi5alkfa9zf14";
> +  };

Please use `fetchFromGitHub` and track a specific tag.
