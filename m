From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp_ethereum: remove
Date: Mon, 30 Nov 2020 03:33:23 +0000
Message-ID: <105421.rc532330411@nixpkgs.nixlore.dev>
In-Reply-To: <105421.rc532329648@nixpkgs.nixlore.dev>
References: <105421@nixpkgs.nixlore.dev> <105421.rc532329648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105421#discussion_r532330411
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -92,6 +93,7 @@ mapAliases ({
>    coprthr = throw "coprthr has been removed."; # added 2019-12-08
>    corebird = throw "corebird was deprecated 2019-10-02: See https://www.patreon.com/posts/corebirds-future-18921328. Please use Cawbird as replacement.";
>    coredumper = throw "coredumper has been removed: abandoned by upstream."; # added 2019-11-16
> +  cpp_ethereum = throw "cpp_ethereum has been removed; abandoned upstream."; # added 2020-11-30

It is not strictly broken *yet* - but likely will be by the time 21.03 is released once the staking updates for Ethereum go live next month
