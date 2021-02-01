From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: init at 3.4.0
Date: Mon, 01 Feb 2021 16:45:03 +0000
Message-ID: <111396.rc567973703@nixpkgs.nixlore.dev>
In-Reply-To: <111396.rc567500879@nixpkgs.nixlore.dev>
References: <111396@nixpkgs.nixlore.dev> <111396.rc567500879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111396#discussion_r567973703
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ovito/default.nix b/pkgs/applications/graphics/ovito/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "stuko";
> +    repo = "ovito";
> +    rev = "v${version}";
> +    sha256 = "1y3wr6yzpsl0qm7cicp2mppfszxd0fgx8hm99in9wff9qd0r16b5";
> +  };
> +
> +  buildInputs = [
> +    cmake

Not a problem. Thanks for reviewing things. I've fixed that now.

Gave me a chance to fix having used `stdenv.mkDerivation` instead of `mkDerivaiton` too (later is overridden to properly wrap Qt applications).
