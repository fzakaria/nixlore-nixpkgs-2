From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: enable tests
Date: Fri, 02 Sep 2022 22:15:22 +0000
Message-ID: <189503.rc962042612@nixpkgs.nixlore.dev>
In-Reply-To: <189503.patch.e68c8e82f12a@nixpkgs.nixlore.dev>
References: <189503@nixpkgs.nixlore.dev> <189503.patch.e68c8e82f12a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189503#discussion_r962042612
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -32,8 +33,20 @@
>  
>  let
>    mkFlag = optset: flag: "-DENABLE_${flag}=${if optset then "on" else "off"}";
> +
> +  # unclear relationship between test data repo versions and poppler

Might be convenient to have it in `passthru` for easier access (will also be needed for an update script anyway).
