From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Mon, 04 Dec 2023 17:01:05 +0000
Message-ID: <256324.rc1414210673@nixpkgs.nixlore.dev>
In-Reply-To: <256324.rc1412854240@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev> <256324.rc1412854240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1414210673
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -34,6 +34,8 @@
>  
>  let
>    originalStdenv = stdenv;
> +in
> +let

I considered it, but there were about 30 more lines of code touched than just leaving the original `let ... in`, so I decided against it :(
