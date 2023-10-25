From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Wed, 25 Oct 2023 12:40:22 +0000
Message-ID: <260240.rc1371691218@nixpkgs.nixlore.dev>
In-Reply-To: <260240.patch.f32c2fd32c18@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.patch.f32c2fd32c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1371691218
X-GitHub-Login: h7x4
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

Lol, never thought about that. Maybe we could [follow the footsteps of IEEE, and license it under Creative Commons BY](https://ieee-dataport.org/documents/rockyou)?

There's also [an interesting thread about it in the debian legal mailing lists](https://lists.debian.org/debian-legal/2016/09/msg00033.html)
