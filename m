From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add changelog
Date: Wed, 13 Oct 2021 05:14:31 +0000
Message-ID: <141449.rc727705238@nixpkgs.nixlore.dev>
In-Reply-To: <141449.rc727701825@nixpkgs.nixlore.dev>
References: <141449@nixpkgs.nixlore.dev> <141449.rc727701825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141449#discussion_r727705238
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -139,6 +139,7 @@ in
>      meta = {
>        description = "Event-driven I/O framework for the V8 JavaScript engine";
>        homepage = "https://nodejs.org";
> +      changelog = "https://github.com/nodejs/node/blob/master/CHANGELOG.md";

Oh, and we can even suffix the url with `#${version}` so it jumps to the relevant section.
