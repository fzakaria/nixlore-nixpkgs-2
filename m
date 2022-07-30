From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Sat, 30 Jul 2022 17:25:04 +0000
Message-ID: <180732.rc933860329@nixpkgs.nixlore.dev>
In-Reply-To: <180732.rc933852961@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.rc933852961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r933860329
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -1,135 +1,228 @@
> [...]
> +    copyDesktopItems
> 
> -  nativeBuildInputs = [ cmake ];
> -  buildInputs = [
> -    bash
> +    cmake
>      pkg-config
> +

I've noted that and can include the change in the next package update. Thank you again for the reviews, I always appreciate them!
