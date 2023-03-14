From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dart: 2.18.4 -> 2.19.3, refactor, and add tests
Date: Tue, 14 Mar 2023 05:37:02 +0000
Message-ID: <219875.rc1134995087@nixpkgs.nixlore.dev>
In-Reply-To: <219875.rc1134704470@nixpkgs.nixlore.dev>
References: <219875@nixpkgs.nixlore.dev> <219875.rc1134704470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219875#discussion_r1134995087
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
> @@ -72,4 +91,4 @@ stdenv.mkDerivation {
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];

ah okay. I think it is because it tries to codesign the test package. will fix
