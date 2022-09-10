From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.17 -> 0.21
Date: Sat, 10 Sep 2022 05:01:25 +0000
Message-ID: <183907.rc967593523@nixpkgs.nixlore.dev>
In-Reply-To: <183907.rc962345435@nixpkgs.nixlore.dev>
References: <183907@nixpkgs.nixlore.dev> <183907.rc962345435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183907#discussion_r967593523
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -21,44 +21,42 @@
> [...]
> +
> +      # seat: Allow to cancel touches
>        (fetchpatch {
> -        name = "allow-to-retrieve-startup-id-via-net-startup-info.patch";
> -        url = "https://github.com/swaywm/wlroots/commit/235bb6f2fcb8ee4174215ba74b5bc2f191c5960a.patch";
> -        sha256 = "sha256-7AWBq12tF/781CmgvTaOvTIiiJMywxRn6eWp+jacdak=";
> +        name = "seat-Allow-to-cancel-touches.patch";
> +        url = "https://gitlab.freedesktop.org/wlroots/wlroots/-/commit/17b2b0663372.patch";

Done.
