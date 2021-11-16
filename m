From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmscout-server: 1.17.1 -> 2.0.1
Date: Tue, 16 Nov 2021 17:44:53 +0000
Message-ID: <118339.rc750519817@nixpkgs.nixlore.dev>
In-Reply-To: <118339.patch.93389d688b1d@nixpkgs.nixlore.dev>
References: <118339@nixpkgs.nixlore.dev> <118339.patch.93389d688b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118339#discussion_r750519817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osmscout-server/default.nix b/pkgs/applications/misc/osmscout-server/default.nix
> @@ -14,44 +14,23 @@ let
> [...]
> +    sha256 = "01j1vwxyflfv6dhhgisv1a2v841xyx8ccas0q79g575s1lg6y765";
>      fetchSubmodules = true;
>    };
>  
> -  # Two patches required to work with valhalla 3.1
> -  patches = [
> -    # require C++14 to match latest Valhalla
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
