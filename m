From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gremlin-console: 3.6.4 -> 3.7.0, gremlin-server: 3.5.2 -> 3.7.0
Date: Mon, 04 Sep 2023 13:36:52 +0000
Message-ID: <253178.rc1314958783@nixpkgs.nixlore.dev>
In-Reply-To: <253178.patch.82ffb4a6bf77@nixpkgs.nixlore.dev>
References: <253178@nixpkgs.nixlore.dev> <253178.patch.82ffb4a6bf77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253178#discussion_r1314958783
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gremlin-server/default.nix b/pkgs/applications/misc/gremlin-server/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "gremlin-server";
> -  version = "3.5.2";
> +  version = "3.7.0";
>    src = fetchzip {
> -    url = "https://downloads.apache.org/tinkerpop/${version}/apache-tinkerpop-gremlin-server-${version}-bin.zip";
> -    sha256 = "sha256-XFI2PQnvIPYjkJhm73TPSpMqH4+/Qv5RxS5iWkfuBg0=";
> +    url =

And here
