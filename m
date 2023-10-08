From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb-bin: Expose version
Date: Sun, 08 Oct 2023 05:40:40 +0000
Message-ID: <258380.rc1349630466@nixpkgs.nixlore.dev>
In-Reply-To: <258380.patch.e1754aad6ab5@nixpkgs.nixlore.dev>
References: <258380@nixpkgs.nixlore.dev> <258380.patch.e1754aad6ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258380#discussion_r1349630466
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix b/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
> @@ -28,7 +28,7 @@ let
>  
>  in
>  buildFHSEnv {
> -  inherit name;

https://github.com/NixOS/nixpkgs/pull/257316 was merged so now it's possible to just `inherit pname version;`
