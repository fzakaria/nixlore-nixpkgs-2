From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: fix indexing statuses in elasticsearch
Date: Thu, 07 Apr 2022 10:10:20 +0000
Message-ID: <167655.rc844960135@nixpkgs.nixlore.dev>
In-Reply-To: <167655.rc844955320@nixpkgs.nixlore.dev>
References: <167655@nixpkgs.nixlore.dev> <167655.rc844955320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167655#discussion_r844960135
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -21,6 +22,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-Ngfs15YKLfSBOKju3BzpZFnenB370jId2G1g9Qy1y5w=";
>    };
>  
> +  patches = [
> +    # Fix indexing statuses in ElasticSearch
> +    (fetchpatch {
> +      url = "https://github.com/mastodon/mastodon/pull/17912.patch";

Updated.
