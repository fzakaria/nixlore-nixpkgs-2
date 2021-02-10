From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podofo: 0.9.6 -> 0.9.7
Date: Wed, 10 Feb 2021 00:12:53 +0000
Message-ID: <112548.rc573344435@nixpkgs.nixlore.dev>
In-Reply-To: <112548.rc573338255@nixpkgs.nixlore.dev>
References: <112548@nixpkgs.nixlore.dev> <112548.rc573338255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112548#discussion_r573344435
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/unstable.nix b/pkgs/applications/office/scribus/unstable.nix
> @@ -43,6 +43,13 @@ mkDerivation rec {
>      sha256 = "sha256-1CV2lVOc+kDerYq9rwTFHjTU10vK1aLJNNCObp1Dt6s=";
>    };
>  
> +  patches = [

Thanks for pinging, the fix LGTM!
