From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abseil-cpp: 20200923.3 -> 20210324.1
Date: Sat, 22 May 2021 14:42:30 +0000
Message-ID: <124030.rc637412042@nixpkgs.nixlore.dev>
In-Reply-To: <124030.patch.a6d48f9c2a8a@nixpkgs.nixlore.dev>
References: <124030@nixpkgs.nixlore.dev> <124030.patch.a6d48f9c2a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124030#discussion_r637412042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -17,25 +17,16 @@
> [...]
> -    sha256 = "1zqgvkaw5vf2d8pwsa34g9jysbpiwplzxc8jyy8kdbzmj8ax3gpg";
> +    sha256 = "0yihrsg8wj4b82xwg1hbn97my8zqd7xhw7dk7wm2axsyvqd6m3b3";
>    };
>  
> -  patches = [
> -    # This patch (on master as of Feb 11, 2021) fixes or-tools failing to respect
> -    # USE_SCIP=OFF and then failing to find scip/scip.h
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
