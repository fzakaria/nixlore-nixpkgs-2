From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpuvis: init at 20210220
Date: Sat, 20 Feb 2021 05:12:55 +0000
Message-ID: <113718.rc579597766@nixpkgs.nixlore.dev>
In-Reply-To: <113718.patch.4bfacbc81391@nixpkgs.nixlore.dev>
References: <113718@nixpkgs.nixlore.dev> <113718.patch.4bfacbc81391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113718#discussion_r579597766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gpuvis/default.nix b/pkgs/development/tools/misc/gpuvis/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = pname;
> +    rev = "edf388d443287cc3b628a2574cacce93d235dce0";
> +    sha256 = "1db5vxzm5a31av2v58vq80hc8wfaigpv9f0dp9q9k6rara84m3qq";
> +  };
> +
> +  patches = [
> +    # python2 is wrongly added in the meson file, upstream PR: https://github.com/mikesart/gpuvis/pull/62
> +    ./0001-meson-remove-python2.patch

I think we can replace this wit ha substituteInPlace.
