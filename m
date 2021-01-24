From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luarocks-nix: update 20190907 -> 20210122
Date: Sun, 24 Jan 2021 00:02:05 +0000
Message-ID: <110467.rc563215311@nixpkgs.nixlore.dev>
In-Reply-To: <110467.patch.2db2a966eaff@nixpkgs.nixlore.dev>
References: <110467@nixpkgs.nixlore.dev> <110467.patch.2db2a966eaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110467#discussion_r563215311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
> @@ -1,14 +1,11 @@
> [...]
>      repo = "luarocks-nix";
> -    rev = "73b8772e56fd39dfffda9e3b13e9eb31e93d5cde";
> -    sha256 = "00jgshygw439pbaxg7yph3ijia6nid9r1br416wdbyl5wqhlhm1y";
> +    rev = "v3.5.0_nix";
> +    sha256 = "sha256-Ea3PVkCaUPO/mvVZtHtD1G9T/Yom28M9oN6duY4ovHk=";
>    };
> -  patches = [
> -    ./darwin-3.1.3.patch

Please remove this patch, too.
