From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkdeveloptool-pine64: init at unstable-2021-09-04
Date: Mon, 23 May 2022 08:13:03 +0000
Message-ID: <173997.rc879146931@nixpkgs.nixlore.dev>
In-Reply-To: <173997.rc878909256@nixpkgs.nixlore.dev>
References: <173997@nixpkgs.nixlore.dev> <173997.rc878909256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173997#discussion_r879146931
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rkdeveloptool-pine64/default.nix b/pkgs/misc/rkdeveloptool-pine64/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta =
> +    let
> +      inherit (lib) maintainers;
> +    in
> +    {
> +      homepage = "https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/";
> +      description = "A tool from Rockchip to communicate with Rockusb devices (pine64 fork)";
> +      license = lib.licenses.gpl2;

The original rkdeveloptool is marked as GPL-2 in nixpkgs (from which most of these files are inherited).
I didn't look much further than that considering that this is a fork, and therefore by extension, also licensed under the same terms.
