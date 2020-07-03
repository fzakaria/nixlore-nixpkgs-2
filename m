From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper: init at 2.0.1
Date: Fri, 03 Jul 2020 08:57:48 +0000
Message-ID: <91647.rc449465666@nixpkgs.nixlore.dev>
In-Reply-To: <91647.patch.313959727797@nixpkgs.nixlore.dev>
References: <91647@nixpkgs.nixlore.dev> <91647.patch.313959727797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91647#discussion_r449465666
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/whisper/default.nix b/pkgs/applications/science/biology/whisper/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildPhase = "make -j $NIX_BUILD_CORES";
> +
> +  meta = with stdenv.lib; {
> +    description = "Short read sequence mapper";
> +    license = licenses.gpl3;
> +    homepage = "https://github.com/refresh-bio/whisper";
> +    maintainers = with maintainers; [ jbedo ];
> +    platforms = platforms.linux;

Is there any reason why it shouldn't build on macOS?
