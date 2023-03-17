From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minidsp: init at 0.1.9
Date: Fri, 17 Mar 2023 20:29:39 +0000
Message-ID: <221696.rc1140678233@nixpkgs.nixlore.dev>
In-Reply-To: <221696.rc1140663739@nixpkgs.nixlore.dev>
References: <221696@nixpkgs.nixlore.dev> <221696.rc1140663739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221696#discussion_r1140678233
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/minidsp/default.nix b/pkgs/applications/audio/minidsp/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [pkg-config];
> +
> +  meta = with lib; {
> +    description = "A control interface for some MiniDSP products";
> +    homepage = "https://github.com/mrene/minidsp-rs";
> +    license = licenses.asl20;
> +    platforms = platforms.linux ++ platforms.darwin;

This is straight from the upstream flake. I make no claims or expectations that the package will work on the other platforms in `platforms.unix`.
