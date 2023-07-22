From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.27-14840-842edbcbe -> 0.0.28-15372-38a5313ed
Date: Sat, 22 Jul 2023 04:28:56 +0000
Message-ID: <244501.rc1271242257@nixpkgs.nixlore.dev>
In-Reply-To: <244501.rc1270885930@nixpkgs.nixlore.dev>
References: <244501@nixpkgs.nixlore.dev> <244501.rc1270885930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244501#discussion_r1271242257
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/rpcs3/default.nix b/pkgs/applications/emulators/rpcs3/default.nix
> @@ -32,8 +24,6 @@ stdenv.mkDerivation {
>      sha256 = rpcs3Sha256;

Convert to SRI. 

Worst case you can prepend `sha256:` before the hash.
