From: "JakDar" <JakDar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zap: 2.7.0 -> 2.10.0
Date: Wed, 17 Feb 2021 16:54:13 +0000
Message-ID: <113164.rc577777698@nixpkgs.nixlore.dev>
In-Reply-To: <113164.rc577638056@nixpkgs.nixlore.dev>
References: <113164@nixpkgs.nixlore.dev> <113164.rc577638056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113164#discussion_r577777698
X-GitHub-Login: JakDar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
> @@ -1,31 +1,26 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "zaproxy";
> -    repo = "zaproxy";
> -    rev =version;
> -    sha256 = "1bz4pgq66v6kxmgj99llacm1d85vj8z78jlgc2z9hv0ha5i57y32";
> +  version = "2.10.0";
> +
> +  src = fetchTarball {

fixed
