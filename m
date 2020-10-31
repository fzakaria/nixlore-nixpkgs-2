From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init libdatrie, libthai, ibus-engines.libthai; build pango with libthai
Date: Sat, 31 Oct 2020 09:17:13 +0000
Message-ID: <102122.rc515476526@nixpkgs.nixlore.dev>
In-Reply-To: <102122.patch.e0e37f42612c@nixpkgs.nixlore.dev>
References: <102122@nixpkgs.nixlore.dev> <102122.patch.e0e37f42612c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102122#discussion_r515476526
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libthai/default.nix b/pkgs/development/libraries/libthai/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  postInstall = ''
> +    installManPage man/man3/*.3
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://linux.thai.net/projects/libthai/";
> +    description = "Set of Thai language support routines";
> +    license = licenses.lgpl21;

Same here.
