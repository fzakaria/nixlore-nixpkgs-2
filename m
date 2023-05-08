From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptomator: 1.6.14 -> 1.8.0
Date: Mon, 08 May 2023 20:27:05 +0000
Message-ID: <200590.rc1187865426@nixpkgs.nixlore.dev>
In-Reply-To: <200590.rc1187830592@nixpkgs.nixlore.dev>
References: <200590@nixpkgs.nixlore.dev> <200590.rc1187830592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200590#discussion_r1187865426
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -21,7 +21,7 @@ let
>      inherit src;
>  
>      nativeBuildInputs = [ jdk maven ];

~I couldn't get the openjfx running with the jre.~

I think in the cross comilation case the jdk would be needed to on the build host. Never tried tough.
