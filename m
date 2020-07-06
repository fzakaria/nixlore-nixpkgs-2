From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itm-tools: init at 2019-11-15
Date: Mon, 06 Jul 2020 09:46:45 +0000
Message-ID: <91552.rc450108243@nixpkgs.nixlore.dev>
In-Reply-To: <91552.r442927644@nixpkgs.nixlore.dev>
References: <91552@nixpkgs.nixlore.dev> <91552.r442927644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91552#discussion_r450108243
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/itmdump/default.nix b/pkgs/development/tools/misc/itmdump/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Tool to parse and dump ITM packets";
> +    homepage = "https://github.com/rust-embedded/itm";
> +    license = with licenses; [ asl20 mit ];
> +    maintainers = with maintainers; [ hh sb0 ];

@sbourdeauducq do you want to be a maintainer?
