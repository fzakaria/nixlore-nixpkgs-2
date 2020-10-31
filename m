From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init libdatrie, libthai, ibus-engines.libthai; build pango with libthai
Date: Sat, 31 Oct 2020 01:33:45 +0000
Message-ID: <102122.rc515440131@nixpkgs.nixlore.dev>
In-Reply-To: <102122.rc514772836@nixpkgs.nixlore.dev>
References: <102122@nixpkgs.nixlore.dev> <102122.rc514772836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102122#discussion_r515440131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatrie/default.nix b/pkgs/development/libraries/libdatrie/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  postInstall = ''
> +    installManPage man/trietool.1
> +  '';
> +
> +  meta = with stdenv.lib;{
> +    homepage = "https://linux.thai.net/~thep/datrie/datrie.html";
> +    description = "This is an implementation of double-array structure for representing trie";
> +    license = licenses.lgpl21;

Maybe we should throw an error if such license is used.
