From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Sun, 29 Oct 2023 17:44:39 +0000
Message-ID: <260240.rc1375480993@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1371700201@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1371700201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1375480993
X-GitHub-Login: h7x4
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

No wait, I had another look into this, curious to find out what kind of subset SecLists had used. Were you looking at the rockyou in parts? Because there is this one: https://github.com/danielmiessler/SecLists/blob/395c945627196b6172e6e83a014c964f805e8d48/Passwords/Leaked-Databases/rockyou.txt.tar.gz
