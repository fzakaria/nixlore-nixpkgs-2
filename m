From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: 2006 -> 2012
Date: Mon, 25 Jan 2021 19:32:50 +0000
Message-ID: <110780.rc563989361@nixpkgs.nixlore.dev>
In-Reply-To: <110780.rc563790645@nixpkgs.nixlore.dev>
References: <110780@nixpkgs.nixlore.dev> <110780.rc563790645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110780#discussion_r563989361
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
> @@ -70,7 +133,7 @@ in stdenv.mkDerivation {
>      ln -s "${vmwareFHSUserEnv}/bin/vmware-view" "$out/bin/"
>    '';
>  
> -  meta = with lib; {
> +  meta = with stdenv.lib; {

Aha, gotcha. Done.
