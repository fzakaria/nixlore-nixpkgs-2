From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credhub-cli: fix build under go1.15
Date: Thu, 31 Dec 2020 21:05:05 +0000
Message-ID: <107940.rc550690940@nixpkgs.nixlore.dev>
In-Reply-To: <107940.rc550295051@nixpkgs.nixlore.dev>
References: <107940@nixpkgs.nixlore.dev> <107940.rc550295051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107940#discussion_r550690940
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/credhub-cli/default.nix b/pkgs/tools/admin/credhub-cli/default.nix
> @@ -11,6 +11,10 @@ buildGoModule rec {
>      sha256 = "1j0i0b79ph2i52cj0qln8wvp6gwhl73akkn026h27vvmlw9sndc2";
>    };
>  
> +  patches = [
> +    ./test.diff

I'm not sure that's safe since the PR hasn't (and may never) get merged into cloudfoundry-incubator - but *shrug*, done.
