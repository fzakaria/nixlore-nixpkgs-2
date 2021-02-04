From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacc: 1.02 -> 1.03
Date: Thu, 04 Feb 2021 10:17:57 +0000
Message-ID: <111888.rc570105468@nixpkgs.nixlore.dev>
In-Reply-To: <111888.patch.e79bae00d6a4@nixpkgs.nixlore.dev>
References: <111888@nixpkgs.nixlore.dev> <111888.patch.e79bae00d6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111888#discussion_r570105468
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gopher/sacc/default.nix b/pkgs/applications/networking/gopher/sacc/default.nix
> @@ -23,7 +24,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "A terminal gopher client";
> -    homepage = "gopher://bitreich.org/1/scm/sacc";
> +    homepage = "https://proxy.vulpes.one/gopher/bitreich.org/1/scm/sacc";

I'm against this: This proxy is operated independently from upstream (as bitreich have chosen not to provide a website via http) and can independently go out of service, change site contents etc.

An URL is an URL, be it http or gopher.
