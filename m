From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halfempty: bump to unreleased version for test suite fix
Date: Mon, 08 Nov 2021 12:45:24 +0000
Message-ID: <145025.rc744689646@nixpkgs.nixlore.dev>
In-Reply-To: <145025.rc744671709@nixpkgs.nixlore.dev>
References: <145025@nixpkgs.nixlore.dev> <145025.rc744671709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145025#discussion_r744689646
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/halfempty/default.nix b/pkgs/development/tools/halfempty/default.nix
> @@ -7,8 +7,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "googleprojectzero";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-YGq6fneAMo2jCpLPrjzRJ0eeOsStKaK5L+lwQfqcfpY=";
> +    rev = "ad15964d0fcaba12e5aca65c8935ebe3f37d7ea3"; # Unreleased fix for https://github.com/googleprojectzero/halfempty/issues/17

Done
