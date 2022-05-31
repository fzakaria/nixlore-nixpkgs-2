From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunpaper: init at unstable-2022-04-01
Date: Tue, 31 May 2022 00:47:05 +0000
Message-ID: <174156.rc885125600@nixpkgs.nixlore.dev>
In-Reply-To: <174156.patch.5b898eb8dead@nixpkgs.nixlore.dev>
References: <174156@nixpkgs.nixlore.dev> <174156.patch.5b898eb8dead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174156#discussion_r885125600
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sunpaper/default.nix b/pkgs/tools/X11/sunpaper/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  installCheckPhase = ''
> +    $out/bin/sunpaper --help > /dev/null
> +  '';
> +
> +  meta = with lib; {
> +    description = "A utility to change wallpaper based on local weather, sunrise and sunset times.";
> +    homepage = "https://github.com/hexive/sunpaper";
> +    license = licenses.free;

I'm afraid it'd be `unfree` by default if you can't get upstream to add a license.
