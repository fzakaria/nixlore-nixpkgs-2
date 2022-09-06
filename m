From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush: look for rush.rc in /etc
Date: Tue, 06 Sep 2022 10:53:24 +0000
Message-ID: <189915.rc963561192@nixpkgs.nixlore.dev>
In-Reply-To: <189915.rc963183475@nixpkgs.nixlore.dev>
References: <189915@nixpkgs.nixlore.dev> <189915.rc963183475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189915#discussion_r963561192
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/rush/default.nix b/pkgs/shells/rush/default.nix
> @@ -12,6 +12,12 @@ stdenv.mkDerivation rec {
>    strictDeps = true;
>    buildInputs = [ bash ];
>  
> +  # Make sure that Rush looks for rush.rc in a directory that user’s can

Fixed.
