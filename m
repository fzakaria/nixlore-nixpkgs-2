From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: fix cross
Date: Sat, 09 Sep 2023 14:21:06 +0000
Message-ID: <225111.rc1320576412@nixpkgs.nixlore.dev>
In-Reply-To: <225111.patch.226fb5e40377@nixpkgs.nixlore.dev>
References: <225111@nixpkgs.nixlore.dev> <225111.patch.226fb5e40377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225111#discussion_r1320576412
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -40,6 +47,19 @@ stdenv.mkDerivation rec {
>    ] ++ lib.optional withRuby ruby
>      ++ lib.optional withSfsexp sfsexp;
>  
> +  patches = [
> +    (fetchpatch {

Too bad upstream uses mailing lists for tracking development... I know its a lot to ask, but are you aware of any attempts to tell them about these issues? It'd be nice to add some comment just in case.
