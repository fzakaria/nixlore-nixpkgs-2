From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: allow custom `submoduleWith` descriptions
Date: Thu, 19 May 2022 15:16:38 +0000
Message-ID: <173621.c1131857017@nixpkgs.nixlore.dev>
In-Reply-To: <173621@nixpkgs.nixlore.dev>
References: <173621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173621#issuecomment-1131857017
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This exists to support type merging, which is a very useful feature.

I know! I'm only saying its implementation could be simplified.

> We do have a type for types, or did you have something else in mind?

I guess what I mean is that currently `optionType` is defined using `mergeOptionDecls`, but the dependency should really be the other way around, with things like `description` or `shorthandOnlyDefinesConfig` as suboptions of the option type. But this sounds like a mine field of infinite recursions.
