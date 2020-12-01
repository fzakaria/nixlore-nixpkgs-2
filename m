From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cacert: fix certificate denylist
Date: Tue, 01 Dec 2020 11:57:00 +0000
Message-ID: <105568.rc533353747@nixpkgs.nixlore.dev>
In-Reply-To: <105568.patch.87f46764926f@nixpkgs.nixlore.dev>
References: <105568@nixpkgs.nixlore.dev> <105568.patch.87f46764926f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105568#discussion_r533353747
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -66,6 +66,10 @@ stdenv.mkDerivation {
>    setupHook = ./setup-hook.sh;
>  
>    passthru.updateScript = ./update.sh;
> +  passthru.tests = [

Usually these are an attribute set.
