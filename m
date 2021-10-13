From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add changelog
Date: Wed, 13 Oct 2021 05:05:16 +0000
Message-ID: <141449.rc727701825@nixpkgs.nixlore.dev>
In-Reply-To: <141449.patch.4a20098f2141@nixpkgs.nixlore.dev>
References: <141449@nixpkgs.nixlore.dev> <141449.patch.4a20098f2141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141449#discussion_r727701825
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -139,6 +139,7 @@ in
>      meta = {
>        description = "Event-driven I/O framework for the V8 JavaScript engine";
>        homepage = "https://nodejs.org";
> +      changelog = "https://github.com/nodejs/node/blob/master/CHANGELOG.md";

I'd prefer to point to the release changelog
```suggestion
      changelog = "https://github.com/nodejs/node/raw/v${version}/doc/changelogs/CHANGELOG_V${majorVersion}.md";
```
