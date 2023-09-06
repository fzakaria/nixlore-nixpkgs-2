From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jack-example-tools: init at 4
Date: Wed, 06 Sep 2023 22:52:54 +0000
Message-ID: <253299.rc1317907780@nixpkgs.nixlore.dev>
In-Reply-To: <253299.patch.9ee9dfac229a@nixpkgs.nixlore.dev>
References: <253299@nixpkgs.nixlore.dev> <253299.patch.9ee9dfac229a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253299#discussion_r1317907780
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/jackaudio/tools.nix b/pkgs/misc/jackaudio/tools.nix
> @@ -0,0 +1,58 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Official examples and tools from the JACK project";
> +    homepage = "https://jackaudio.org";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.unix;
> +    broken = stdenv.isDarwin;

you might want to add the `meta.sourceProvenance` attribute
