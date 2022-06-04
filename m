From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sat, 04 Jun 2022 15:04:34 +0000
Message-ID: <176146.c1146630000@nixpkgs.nixlore.dev>
In-Reply-To: <176146@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#issuecomment-1146630000
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose another potential complaint is that we're using a markdown processor, `mistune`, that isn't the one used for the rest of the manual, and isn't the one used in the Nix (package) manual either. It [is](https://github.com/lepture/mistune/blob/master/docs/index.rst) "compatible with sane CommonMark rules."
> We may want to review the [plugins](https://github.com/lepture/mistune/blob/master/docs/plugins.rst) but otherwise it seems we're good.

we really only chose mistune because it's a commonmark parser available in python that doesn't enlarge the docs closure by too much. anything else that can parse markdown into an ast would be fine. even shelling out to the favored markdown processor and have it dump an ast wouldn't be a problem, we think.
