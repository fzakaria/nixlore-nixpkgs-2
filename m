From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 20.0.2 -> 20.0.7
Date: Thu, 04 Jun 2020 05:40:02 +0000
Message-ID: <89105.rc435003751@nixpkgs.nixlore.dev>
In-Reply-To: <89105.rc431784853@nixpkgs.nixlore.dev>
References: <89105@nixpkgs.nixlore.dev> <89105.rc431784853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89105#discussion_r435003751
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -27,7 +27,9 @@
>  with stdenv.lib;
>  
>  let
> -  version = "20.0.2";
> +  # Release calendar: https://www.mesa3d.org/release-calendar.html
> +  # Release frequency: https://www.mesa3d.org/releasing.html#schedule
> +  version = "20.0.7"; # Update only to the final (last planned) release (i.e. X.Y.MAX)?

Ah, the rebuild ideas are here: https://github.com/NixOS/nixpkgs/issues/44831
