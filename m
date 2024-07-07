From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidof: init at unstable-2005-01-25
Date: Sun, 07 Jul 2024 00:40:29 +0000
Message-ID: <254432.rc1667502942@nixpkgs.nixlore.dev>
In-Reply-To: <254432.rc1320859661@nixpkgs.nixlore.dev>
References: <254432@nixpkgs.nixlore.dev> <254432.rc1320859661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254432#discussion_r1667502942
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pidof/package.nix b/pkgs/by-name/pi/pidof/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    install pidof.1 -Dt $out/share/man/man1/
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A utility to display the PID number for a given process name";
> +    platforms = with platforms; darwin;
> +    # Manpage says "This is free software", so I guess that's what it is?

No, feel free to take over.
