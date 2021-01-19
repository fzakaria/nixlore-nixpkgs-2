From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetpan: 1.9.3 -> 1.9.4
Date: Tue, 19 Jan 2021 10:22:37 +0000
Message-ID: <99332.rc560068596@nixpkgs.nixlore.dev>
In-Reply-To: <99332.rc559705089@nixpkgs.nixlore.dev>
References: <99332@nixpkgs.nixlore.dev> <99332.rc559705089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99332#discussion_r560068596
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libetpan/default.nix b/pkgs/development/libraries/libetpan/default.nix
> @@ -1,31 +1,29 @@
> [...]
> -  nativeBuildInputs = [ libtool autoconf automake ];
> +  nativeBuildInputs = [ autoconf automake libtool pkg-config ];
>  
>    buildInputs = [ openssl ];
>  
>    configureScript = "./autogen.sh";
>  
>    meta = with stdenv.lib; {

I have updated the PR.
