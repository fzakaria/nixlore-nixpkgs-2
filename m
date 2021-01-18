From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-cpp: 1.8.2 -> 1.10.0
Date: Mon, 18 Jan 2021 02:41:05 +0000
Message-ID: <97154.rc559288140@nixpkgs.nixlore.dev>
In-Reply-To: <97154.rc559262987@nixpkgs.nixlore.dev>
References: <97154@nixpkgs.nixlore.dev> <97154.rc559262987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97154#discussion_r559288140
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/avro-c++/default.nix b/pkgs/development/libraries/avro-c++/default.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation {
>      description = "A C++ library which implements parts of the Avro Specification";
>      homepage = "https://avro.apache.org/";
>      license = stdenv.lib.licenses.asl20;

This won't eval as `lib` is not in scope.
