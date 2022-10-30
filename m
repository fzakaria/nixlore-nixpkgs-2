From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Sun, 30 Oct 2022 10:30:58 +0000
Message-ID: <194345.rc1008828994@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc986743956@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc986743956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1008828994
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache.nix b/pkgs/build-support/binary-cache.nix
> @@ -0,0 +1,77 @@
> [...]
> +    . .attrs.sh
> +
> +    export out=''${outputs[out]}
> +
> +    mkdir $out
> +    mkdir $out/nar
> +
> +    python <<EOF

Please put it in a separate file.
