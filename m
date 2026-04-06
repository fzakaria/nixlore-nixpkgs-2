From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Mon, 06 Apr 2026 13:23:44 +0000
Message-ID: <181866.rc3039652035@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc3039203423@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc3039203423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3039652035
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xu/xu4/package.nix b/pkgs/by-name/xu/xu4/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    makeWrapper $out/share/xu4 $out/bin/xu4 --chdir $out/share
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://xu4.sourceforge.net/";
> +    description = "Remake of the computer game Ultima IV";
> +    license = licenses.gpl2Plus;
> +    platforms = [ "x86_64-linux" ];

I don't have an aarch64-linux machine right now to test it
