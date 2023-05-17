From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nickel: 0.3.1 -> 1.0.0, nls: init at 1.0.0
Date: Wed, 17 May 2023 23:30:19 +0000
Message-ID: <232413.rc1197161924@nixpkgs.nixlore.dev>
In-Reply-To: <232413.patch.7032402b432b@nixpkgs.nixlore.dev>
References: <232413@nixpkgs.nixlore.dev> <232413.patch.7032402b432b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232413#discussion_r1197161924
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nickel/default.nix b/pkgs/development/interpreters/nickel/default.nix
> @@ -1,20 +1,23 @@
> [...]
>      repo = pname;
>      rev = "refs/tags/${version}"; # because pure ${version} doesn't work
> -    hash = "sha256-bUUQP7ze0j8d+VEckexDOferAgAHdKZbdKR3q0TNOeE=";
> +    hash = "sha256-8peoO3B5LHKiTUyDLpe0A2xg82LPI7l2vuGdyNhV478=";
>    };
>  
> -  cargoSha256 = "sha256-E8eIUASjCIVsZhptbU41VfK8bFmA4FTT3LVagLrgUso=";
> +  cargoSha256 = "sha256-lrRCc5kUekUHrJTznR8xRiLVgQLJ/PsMP967PS41UJU=";

Does `cargoHash` work here?
