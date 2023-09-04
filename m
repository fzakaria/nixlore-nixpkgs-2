From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gremlin-console: 3.6.4 -> 3.7.0, gremlin-server: 3.5.2 -> 3.7.0
Date: Mon, 04 Sep 2023 13:36:32 +0000
Message-ID: <253178.rc1314958470@nixpkgs.nixlore.dev>
In-Reply-To: <253178.patch.7e46f059b695@nixpkgs.nixlore.dev>
References: <253178@nixpkgs.nixlore.dev> <253178.patch.7e46f059b695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253178#discussion_r1314958470
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gremlin-console/default.nix b/pkgs/applications/misc/gremlin-console/default.nix
> @@ -2,10 +2,11 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "gremlin-console";
> -  version = "3.6.4";
> +  version = "3.7.0";
>    src = fetchzip {
> -    url = "https://downloads.apache.org/tinkerpop/${version}/apache-tinkerpop-gremlin-console-${version}-bin.zip";
> -    sha256 = "sha256-3fZA0U7dobr4Zsudin9OmwcYUw8gdltUWFTVe2l8ILw=";
> +    url =

Here
