From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Fri, 27 Oct 2023 14:41:46 +0000
Message-ID: <260240.rc1374681328@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1371700201@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1371700201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1374681328
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockyou/package.nix b/pkgs/by-name/ro/rockyou/package.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, fetchFromGitLab
> +, stdenvNoCC
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "rockyou";
> +  version = "unstable-2023-05-12";

Oh I missed that it is also in SecLists. I'll try to figure something out, doing some sort of package alias that just references seclists and only copies rockyou is probably the best way to go about it, it might take me some time to come back to this since my backlog is currently very long, sorry :/
