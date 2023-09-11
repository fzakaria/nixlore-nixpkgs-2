From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidof: init at unstable-2005-01-25
Date: Mon, 11 Sep 2023 01:46:07 +0000
Message-ID: <254432.rc1320917077@nixpkgs.nixlore.dev>
In-Reply-To: <254432.rc1320859661@nixpkgs.nixlore.dev>
References: <254432@nixpkgs.nixlore.dev> <254432.rc1320859661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254432#discussion_r1320917077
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

Obviously not but you don't actually need to use "legal terms" to form a license. "Do whatever tf you want with it" is also a license for example and those certainly aren't "legal terms". You usually do want to use clear language to be clear but you technically don't have to.

I'll wait a few days for the author to clarify and declare it unfree afterwards.
