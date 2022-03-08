From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Tue, 08 Mar 2022 11:53:44 +0000
Message-ID: <161522.rc821591000@nixpkgs.nixlore.dev>
In-Reply-To: <161522.patch.5fb9ee7f05e4@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.patch.5fb9ee7f05e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r821591000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/dxvk.nix b/pkgs/misc/dxvk/dxvk.nix
> @@ -0,0 +1,52 @@
> [...]
> +      done
> +    done
> +  '';
> +
> +  mesonFlags =
> +    let
> +      arch = if stdenv.is32bit then "32" else "64";
> +    in

This could also be inlined but not important.
