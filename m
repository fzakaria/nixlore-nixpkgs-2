From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bucklespring: init at 2021-01-21
Date: Fri, 22 Jan 2021 10:50:03 +0000
Message-ID: <110454.rc562548829@nixpkgs.nixlore.dev>
In-Reply-To: <110454.rc562529941@nixpkgs.nixlore.dev>
References: <110454@nixpkgs.nixlore.dev> <110454.rc562529941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110454#discussion_r562548829
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bucklespring/default.nix b/pkgs/applications/audio/bucklespring/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +, openal
> +, alure
> +, libXtst
> +, libX11
> +}:
> +
> +with lib;

i'm not going to add `lib.` in front of every `optionals`, that's ugly

but using it at meta is redundant xD
