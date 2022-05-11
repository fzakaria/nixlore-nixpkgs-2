From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_17: 1.17.9 -> 1.17.10
Date: Wed, 11 May 2022 12:04:46 +0000
Message-ID: <172553.rc870218114@nixpkgs.nixlore.dev>
In-Reply-To: <172553.rc870204168@nixpkgs.nixlore.dev>
References: <172553@nixpkgs.nixlore.dev> <172553.rc870204168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172553#discussion_r870218114
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
> @@ -167,7 +167,6 @@ stdenv.mkDerivation rec {
>      ./remove-test-pie-1.15.patch
>      ./creds-test.patch
>      ./go-1.9-skip-flaky-19608.patch
> -    ./go-1.9-skip-flaky-20072.patch

Original issue was closed years ago so I guess it is fine to drop it.
