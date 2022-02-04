From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 6.0.1 -> 7.0.0
Date: Fri, 04 Feb 2022 23:47:01 +0000
Message-ID: <158157.rc799884800@nixpkgs.nixlore.dev>
In-Reply-To: <158157.rc799796451@nixpkgs.nixlore.dev>
References: <158157@nixpkgs.nixlore.dev> <158157.rc799796451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158157#discussion_r799884800
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -117,6 +125,7 @@ stdenv.mkDerivation rec {
>      rapidjson
>      re2
>      snappy
> +    sqlite

Fixed, it's only used for testing, so I moved it to `installCheckInputs`.
