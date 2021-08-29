From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: Add patch that fixes enableDebugging gnucash
Date: Sun, 29 Aug 2021 02:42:18 +0000
Message-ID: <135957.rc697945569@nixpkgs.nixlore.dev>
In-Reply-To: <135957.rc697883674@nixpkgs.nixlore.dev>
References: <135957@nixpkgs.nixlore.dev> <135957.rc697883674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135957#discussion_r697945569
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -33,6 +33,13 @@ stdenv.mkDerivation rec {
>      sha256 = "0csp8iddhc901vv09gl5lj970g6ili696vwj4vdpkiprp7gh26r5";
>    };
>  
> +  patches = [
> +    (fetchpatch {

done, the comment should address those questions. let me knpow if I should write anything else or clarify something
