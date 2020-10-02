From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetpan: 1.9.3 -> 1.9.4
Date: Fri, 02 Oct 2020 09:26:29 +0000
Message-ID: <99332.rc498713456@nixpkgs.nixlore.dev>
In-Reply-To: <99332.rc498635904@nixpkgs.nixlore.dev>
References: <99332@nixpkgs.nixlore.dev> <99332.rc498635904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99332#discussion_r498713456
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libetpan/default.nix b/pkgs/development/libraries/libetpan/default.nix
> @@ -1,31 +1,29 @@
> [...]
>  
>    buildInputs = [ openssl ];
>  
>    configureScript = "./autogen.sh";
>  
>    meta = with stdenv.lib; {
> -    description = "An efficient, portable library for different kinds of mail access: IMAP, SMTP, POP, and NNTP";
> +    description = "Mail Framework for C Language";

It doesn't have to be exactly the same ;).
