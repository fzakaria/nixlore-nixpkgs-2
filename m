From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.6.0 -> 3.8.0
Date: Sun, 24 Jan 2021 05:13:31 +0000
Message-ID: <110652.rc563239076@nixpkgs.nixlore.dev>
In-Reply-To: <110652.rc563225985@nixpkgs.nixlore.dev>
References: <110652@nixpkgs.nixlore.dev> <110652.rc563225985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110652#discussion_r563239076
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -61,8 +64,8 @@ in stdenv.mkDerivation rec {
>  
>      # to get hash values use nix-build -A code-server.prefetchYarnCache
>      outputHash = {
> -      x86_64-linux = "1443qwkllb714s4qw3b9y1mcc6p2ykgc02pw2k3z2gczvvr0g8qv";
> -      aarch64-linux = "1443qwkllb714s4qw3b9y1mcc6p2ykgc02pw2k3z2gczvvr0g8qv";

I had removed it since it wasn't in `meta.platforms`, I'll add it back though
