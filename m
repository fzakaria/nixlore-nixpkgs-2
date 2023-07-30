From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] studio-link: init at 21.0.7
Date: Sun, 30 Jul 2023 16:41:20 +0000
Message-ID: <213010.rc1278590376@nixpkgs.nixlore.dev>
In-Reply-To: <213010.patch.c6fa4e7e6b7b@nixpkgs.nixlore.dev>
References: <213010@nixpkgs.nixlore.dev> <213010.patch.c6fa4e7e6b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213010#discussion_r1278590376
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/studio-link/default.nix b/pkgs/applications/audio/studio-link/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  installPhase = ''
> +    install -D -m755 studio-link-standalone-v* $out/bin/studio-link
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://studio.link";
> +    description = "High quality Audio-over-IP Connections";

License missing. It'd also be nice to include a link to source code, if available, for non German speakers.
