From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love: updates, fetch from GitHub, refactor name to pname + version, etc
Date: Sat, 15 Jan 2022 09:05:21 +0000
Message-ID: <155069.rc785288412@nixpkgs.nixlore.dev>
In-Reply-To: <155069.rc785274953@nixpkgs.nixlore.dev>
References: <155069@nixpkgs.nixlore.dev> <155069.rc785274953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155069#discussion_r785288412
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/love/0.9.nix b/pkgs/development/interpreters/love/0.9.nix
> @@ -6,11 +6,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "love";
> -  version = "0.9.1";
> +  version = "0.9.2";

Broken since 2019, should we just drop it and maybe also 0.7/0.8? I highly doubt someone is using these old versions.
