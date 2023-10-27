From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Fri, 27 Oct 2023 14:24:19 +0000
Message-ID: <260240.rc1374659104@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1371691218@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1371691218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1374659104
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockyou/package.nix b/pkgs/by-name/ro/rockyou/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  installPhase = ''
> +    install -m 444 -D rockyou.txt $out/share/wordlists/rockyou.txt
> +  '';
> +
> +  meta = with lib; {
> +    description = "A famous wordlist often used for brute force attacks";
> +    homepage = "https://www.kali.org/tools/wordlists/";
> +    license = "unknown";

I would be fine with adding creative commons the license that ieee uses to distribute the files, but then we might want to also pull the file from them and I don't if we can since it requires a account to download them.
