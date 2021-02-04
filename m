From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacc: 1.02 -> 1.03
Date: Thu, 04 Feb 2021 10:15:38 +0000
Message-ID: <111888.rc570103812@nixpkgs.nixlore.dev>
In-Reply-To: <111888.patch.e79bae00d6a4@nixpkgs.nixlore.dev>
References: <111888@nixpkgs.nixlore.dev> <111888.patch.e79bae00d6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111888#discussion_r570103812
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gopher/sacc/default.nix b/pkgs/applications/networking/gopher/sacc/default.nix
> @@ -1,14 +1,15 @@
> [...]
>    pname = "sacc";
> -  version = "1.02";
> +  version = "1.03";
>  
> -  src = fetchurl {
> -    url = "ftp://bitreich.org/releases/sacc/sacc-${version}.tgz";
> -    sha512 = "18ja95cscgjaj1xqn70dj0482f76d0561bdcc47flqfsjh4mqckjqr65qv7awnw6rzm03i5cp45j1qx12y0y83skgsar4pplmy8q014";
> +  src = fetchgit {

`1.03` is also available via ftp and using a release tar ball is preferable over `fetchgit`.
