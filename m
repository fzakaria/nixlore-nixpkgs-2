From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: patch CVE-2023-5217 and CVE-2023-44488
Date: Mon, 09 Oct 2023 20:09:41 +0000
Message-ID: <259881.rc1350749811@nixpkgs.nixlore.dev>
In-Reply-To: <259881.rc1350641650@nixpkgs.nixlore.dev>
References: <259881@nixpkgs.nixlore.dev> <259881.rc1350641650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259881#discussion_r1350749811
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sip/freeswitch/default.nix b/pkgs/servers/sip/freeswitch/default.nix
> @@ -110,6 +126,15 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> +  ## TODO Validate with the next upstream release
> +  pathces = [

Unless I'm missing something this change is still needed.
