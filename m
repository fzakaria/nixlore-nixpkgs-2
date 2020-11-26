From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert beam docs to commonmark (see #104962)
Date: Thu, 26 Nov 2020 11:51:58 +0000
Message-ID: <105007.rc530976037@nixpkgs.nixlore.dev>
In-Reply-To: <105007.rc530916783@nixpkgs.nixlore.dev>
References: <105007@nixpkgs.nixlore.dev> <105007.rc530916783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105007#discussion_r530976037
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -0,0 +1,116 @@
> [...]
> +## How to Install BEAM Packages
> +
> +BEAM builders are not registered at the top level, simply because they
> +are not relevant to the vast majority of Nix users. To install any of
> +those builders into your profile, refer to them by their attribute path
> +`beamPackages.rebar3`:
> +
> +    $ nix-env -f "<nixpkgs>" -iA beamPackages.rebar3

Unfortunately, this is a regression in terms of usability (`$` is now unmarked so it will be selected when a person double clicks the line, making copying very annoying) but unless we keep `screen` tags (they are actually not so much noise compared to markdown so maybe that would be fine), it is not really expressible in markdown.

**Edit:** To clarify, this is important to me, but I realize many people do not care about this use case so I would not block on this.
