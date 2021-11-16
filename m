From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: 0.16.2 -> 0.16.3
Date: Tue, 16 Nov 2021 10:52:36 +0000
Message-ID: <145754.rc750145829@nixpkgs.nixlore.dev>
In-Reply-To: <145754.rc749498921@nixpkgs.nixlore.dev>
References: <145754@nixpkgs.nixlore.dev> <145754.rc749498921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145754#discussion_r750145829
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/marktext/default.nix b/pkgs/applications/misc/marktext/default.nix
> @@ -2,16 +2,21 @@
>  
>  let
>    pname = "marktext";
> -  version = "v0.16.2";
> -in
> -appimageTools.wrapType2 rec {
> +  version = "v0.16.3";
>    name = "${pname}-${version}-binary";

Cool, didn't know that. I would be happy to change this but given the recency of you introducing support for this ... that breaks backporting, no?
