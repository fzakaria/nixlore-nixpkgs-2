From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush: look for rush.rc in /etc
Date: Tue, 06 Sep 2022 01:40:34 +0000
Message-ID: <189915.rc963183475@nixpkgs.nixlore.dev>
In-Reply-To: <189915@nixpkgs.nixlore.dev>
References: <189915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189915#discussion_r963183475
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/rush/default.nix b/pkgs/shells/rush/default.nix
> @@ -12,6 +12,12 @@ stdenv.mkDerivation rec {
>    strictDeps = true;
>    buildInputs = [ bash ];
>  
> +  # Make sure that Rush looks for rush.rc in a directory that user’s can

Spelling nit:

```suggestion
  # Make sure that Rush looks for rush.rc in a directory that users can
```
