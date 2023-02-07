From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp3,ngtcp2: add curlHTTP3 to passthru.tests
Date: Tue, 07 Feb 2023 16:31:42 +0000
Message-ID: <215017.rc1098905886@nixpkgs.nixlore.dev>
In-Reply-To: <215017.rc1098086077@nixpkgs.nixlore.dev>
References: <215017@nixpkgs.nixlore.dev> <215017.rc1098086077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215017#discussion_r1098905886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp3/default.nix b/pkgs/development/libraries/nghttp3/default.nix
> @@ -26,6 +27,10 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>    enableParallelBuilding = true;
>  
> +  passthru.tests {

I should not just cherry-pick changes from old branches of mine
