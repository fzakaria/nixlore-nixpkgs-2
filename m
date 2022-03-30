From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Mass expanding of platforms from linux to unix
Date: Wed, 30 Mar 2022 06:18:49 +0000
Message-ID: <166371.rc838156109@nixpkgs.nixlore.dev>
In-Reply-To: <166371.patch.ab32ac8a2bb5@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev> <166371.patch.ab32ac8a2bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371#discussion_r838156109
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/aardvark-dns/default.nix b/pkgs/tools/networking/aardvark-dns/default.nix
> @@ -21,6 +21,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/containers/aardvark-dns";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ ] ++ teams.podman.members;
> -    platforms = platforms.linux;

Why?
