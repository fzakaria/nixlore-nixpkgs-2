From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacc: 1.02 -> 1.03
Date: Thu, 04 Feb 2021 10:25:33 +0000
Message-ID: <111888.rc570110480@nixpkgs.nixlore.dev>
In-Reply-To: <111888.rc570103812@nixpkgs.nixlore.dev>
References: <111888@nixpkgs.nixlore.dev> <111888.rc570103812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111888#discussion_r570110480
X-GitHub-Login: 06kellyjac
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

Okiedokie I'll revert
