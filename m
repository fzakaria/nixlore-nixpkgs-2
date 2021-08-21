From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inputplug: init at 0.4.0
Date: Sat, 21 Aug 2021 16:52:56 +0000
Message-ID: <134949.rc693376790@nixpkgs.nixlore.dev>
In-Reply-To: <134949.rc693363584@nixpkgs.nixlore.dev>
References: <134949@nixpkgs.nixlore.dev> <134949.rc693363584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134949#discussion_r693376790
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/inputplug/default.nix b/pkgs/tools/X11/inputplug/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    inherit pname version;
> +    sha256 = "00gv2i2pxy56l6ysslbscxinr4r0mpk9p2ivkrnjnwhc8j3v8v7h";
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles pkg-config ];
> +  buildInputs = [ libbsd ];
> +
> +  cargoHash = "sha256:161kz47d4psfvh0vm98k8qappg50lpsw1ybyy7s3g3bp6ivfz8jv";

it should be `cargoSha256` not `cargoHash256`
