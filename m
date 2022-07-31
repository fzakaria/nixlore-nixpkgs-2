From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sptlrx: 0.2.0 -> 1.0.0
Date: Sun, 31 Jul 2022 14:33:02 +0000
Message-ID: <183942.rc933996027@nixpkgs.nixlore.dev>
In-Reply-To: <183942.rc933993929@nixpkgs.nixlore.dev>
References: <183942@nixpkgs.nixlore.dev> <183942.rc933993929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183942#discussion_r933996027
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sptlrx/default.nix b/pkgs/applications/audio/sptlrx/default.nix
> @@ -2,25 +2,23 @@
> [...]
>    ldflags = [ "-s" "-w" ];
>  
>    passthru = {
>      updateScript = nix-update-script { attrPath = pname; };
>      tests.version = testers.testVersion {
>        package = sptlrx;
> -      # TODO Wrong version in `0.2.0`. Has been fixed upstream.
> -      version = "v0.1.0";

Oh yeah, I didn't even notice that. Should be fixed now.
