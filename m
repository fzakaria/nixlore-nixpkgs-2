From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Fri, 27 Oct 2023 14:26:56 +0000
Message-ID: <260240.rc1374662419@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1371790509@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1371790509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1374662419
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +, rockyou
> +, runtimeShell
> +, seclists
> +, symlinkJoin
> +, tree
> +, wfuzz
> +, lists ? [
> +    nmap

yes it would. I don't really care what we add to the default lists we can also opt for just lists that add text files, if you prefer we do that, or do a extra derivation that inherits version and source from the nmap package but only outputs the nmap wordlist.
