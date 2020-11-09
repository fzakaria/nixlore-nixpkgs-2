From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulseaudio: add hsphfpd support
Date: Mon, 09 Nov 2020 19:38:04 +0000
Message-ID: <103225.rc520071706@nixpkgs.nixlore.dev>
In-Reply-To: <103225.patch.0f83b301aa78@nixpkgs.nixlore.dev>
References: <103225@nixpkgs.nixlore.dev> <103225.patch.0f83b301aa78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103225#discussion_r520071706
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/hsphfpd.nix b/pkgs/servers/pulseaudio/hsphfpd.nix
> @@ -0,0 +1,46 @@
> [...]
> +      wrapProgram "$f" --set PERL5LIB "${perlPackages.makePerlPath perlLibs}"
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Bluetooth HSP/HFP daemon";
> +    homepage = "https://github.com/pali/hsphfpd-prototype";
> +    license = licenses.lgpl2Plus;

IIRC this is under Perl artistic license.
