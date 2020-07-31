From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.binwalk: add dependencies
Date: Fri, 31 Jul 2020 16:35:04 +0000
Message-ID: <94268.rc463712918@nixpkgs.nixlore.dev>
In-Reply-To: <94268.rc463417521@nixpkgs.nixlore.dev>
References: <94268@nixpkgs.nixlore.dev> <94268.rc463417521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94268#discussion_r463712918
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cramfsprogs/default.nix b/pkgs/os-specific/linux/cramfsprogs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mv cramfsck $out/bin/
> +    mv mkcramfs $out/bin/
> +  '';
> +
> +  buildInputs = [ zlib ];
> +
> +  meta = with stdenv.lib; {
> +    description = "";

please add description
