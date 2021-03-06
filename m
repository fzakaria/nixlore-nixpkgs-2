From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitlbee-facebook: 1.2.1 -> 1.2.2
Date: Sat, 06 Mar 2021 20:14:09 +0000
Message-ID: <115285.rc588925724@nixpkgs.nixlore.dev>
In-Reply-To: <115285.patch.58efdbb96aa2@nixpkgs.nixlore.dev>
References: <115285@nixpkgs.nixlore.dev> <115285.patch.58efdbb96aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115285#discussion_r588925724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
> @@ -2,26 +2,15 @@
> [...]
> -    sha256 = "1yjhjhk3jzjip13lq009vlg84lm2lzwhac5jy0aq3vkcz6rp94rc";
> +    sha256 = "1qiiiq17ybylbhwgbwsvmshb517589r8yy5rsh1rfaylmlcxyy7z";
>    };
>  
> -  # TODO: This patch should be included with the next release after v1.2.1
> -  #       these lines should be removed when this happens.
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
