From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide (darwin): fix or enable darwin build for many packages (3)
Date: Mon, 08 Mar 2021 18:18:10 +0000
Message-ID: <115424.rc589644291@nixpkgs.nixlore.dev>
In-Reply-To: <115424.patch.30350ec028f4@nixpkgs.nixlore.dev>
References: <115424@nixpkgs.nixlore.dev> <115424.patch.30350ec028f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115424#discussion_r589644291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ripmime/default.nix b/pkgs/tools/networking/ripmime/default.nix
> @@ -8,6 +8,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0sj06ibmlzy34n8v0mnlq2gwidy7n2aqcwgjh0xssz3vi941aqc9";
>    };
>  
> +  buildInputs = [ libiconv ];

Is that only required for darwin?
