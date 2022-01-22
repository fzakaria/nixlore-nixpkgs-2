From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjfx17: init at 17.0.0.1+1
Date: Sat, 22 Jan 2022 11:23:31 +0000
Message-ID: <155746.rc790132607@nixpkgs.nixlore.dev>
In-Reply-To: <155746.rc789416518@nixpkgs.nixlore.dev>
References: <155746@nixpkgs.nixlore.dev> <155746.rc789416518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155746#discussion_r790132607
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/17.nix b/pkgs/development/compilers/openjdk/openjfx/17.nix
> @@ -0,0 +1,116 @@
> [...]
> +    '';
> +
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +    # Downloaded AWT jars differ by platform.
> +    outputHash = {
> +      x86_64-linux = "sha256-dV7/U5GpFxhI13smZ587C6cVE4FRNPY0zexZkYK4Yqo=";
> +      i686-linux = "0hx69p2z96p7jbyq4r20jykkb8gx6r8q2cj7m30pldlsw3650bqa";

This is acutally not needed anymore. i386 is no longer supported and aarch64 has the same hash as x86_64.
