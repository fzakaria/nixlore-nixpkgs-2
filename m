From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pe-bear: init at 0.6.1
Date: Sun, 27 Nov 2022 18:23:22 +0000
Message-ID: <203139.rc1032989724@nixpkgs.nixlore.dev>
In-Reply-To: <203139.rc1032843201@nixpkgs.nixlore.dev>
References: <203139@nixpkgs.nixlore.dev> <203139.rc1032843201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203139#discussion_r1032989724
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pe-bear/default.nix b/pkgs/applications/misc/pe-bear/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [
> +    qtbase
> +  ];
> +
> +  meta = with lib; {
> +    description = "Portable Executable reversing tool with a friendly GUI";
> +    homepage = "https://hshrzd.wordpress.com/pe-bear/";
> +    license = licenses.gpl2Only;

I've added the licenses of the vendored libs.
