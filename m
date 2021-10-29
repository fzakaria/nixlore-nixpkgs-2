From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Fri, 29 Oct 2021 11:54:22 +0000
Message-ID: <126411.rc739168966@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc734714991@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc734714991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r739168966
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "lib" "dev" "man" ];
>  
> +  patches = [ ./0001-TargetConditionals.patch ];

Ah, I neglected to push because I was trying to get through your entire review and test thoroughly first. But then I found out this bump can't make it into the release so I shifted focus back to the SDK bump. I have yet to address the other LLVM versions but I will push what I have so far.
