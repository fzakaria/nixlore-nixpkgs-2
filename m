From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: document what `scriptArgs` is for
Date: Thu, 22 Dec 2022 15:00:23 +0000
Message-ID: <207268.c1362940973@nixpkgs.nixlore.dev>
In-Reply-To: <207268@nixpkgs.nixlore.dev>
References: <207268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207268#issuecomment-1362940973
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice to have manpage links working in `options.html`. I think we could

- split out the manpage → URL mapping into a JSON file or whatever lua can parse
- duplicate the `link-unix-man-references.lua` logic [here]( https://github.com/NixOS/nixpkgs/blob/8de585e60b7349fa6d02c2582dd07c0acc512d04/nixos/lib/make-options-doc/mergeJSON.py#L121)
