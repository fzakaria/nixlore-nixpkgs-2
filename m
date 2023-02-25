From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: keep sorted
Date: Sat, 25 Feb 2023 23:49:55 +0000
Message-ID: <218308.rc1117995457@nixpkgs.nixlore.dev>
In-Reply-To: <218308.patch.4a694fc50007@nixpkgs.nixlore.dev>
References: <218308@nixpkgs.nixlore.dev> <218308.patch.4a694fc50007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218308#discussion_r1117995457
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/check-maintainers-sorted.nix b/maintainers/scripts/check-maintainers-sorted.nix
> @@ -0,0 +1,57 @@
> +with builtins;
> +
> +let
> +  maintainers = import ../maintainer-list.nix;
> +  toLower = replaceStrings

pretty sure we already have `lib.toLower`
