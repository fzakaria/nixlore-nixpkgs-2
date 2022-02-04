From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 6.0.1 -> 7.0.0
Date: Fri, 04 Feb 2022 20:40:21 +0000
Message-ID: <158157.rc799796451@nixpkgs.nixlore.dev>
In-Reply-To: <158157.patch.be83d5bb389d@nixpkgs.nixlore.dev>
References: <158157@nixpkgs.nixlore.dev> <158157.patch.be83d5bb389d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158157#discussion_r799796451
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -117,6 +125,7 @@ stdenv.mkDerivation rec {
>      rapidjson
>      re2
>      snappy
> +    sqlite

Is that one required unconditionally?
