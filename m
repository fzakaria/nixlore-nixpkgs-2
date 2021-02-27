From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Sat, 27 Feb 2021 18:04:41 +0000
Message-ID: <102225.rc584168441@nixpkgs.nixlore.dev>
In-Reply-To: <102225.rc563200493@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev> <102225.rc563200493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#discussion_r584168441
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsrht/default.nix b/pkgs/build-support/fetchsrht/default.nix
> @@ -0,0 +1,29 @@
> +{ fetchzip, lib }:
> +
> +{ user ? null
> +, group ? null

I guess you are right, I overthought that a lot…
