From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: load plug / pathogen plugins before customRC
Date: Mon, 07 Jun 2021 10:19:51 +0000
Message-ID: <125911.c855804155@nixpkgs.nixlore.dev>
In-Reply-To: <125911@nixpkgs.nixlore.dev>
References: <125911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125911#issuecomment-855804155
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason you use the plug implementation

Barely any reason, really. I actually only just switched to it, because my old config broke. I needed to update and honestly the `plug` instructions seemed clearest on [the instructions](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md). Just a list of plugins, easy.

In particular `vam` needs separate `knownPlugins` and `pluginDictionaries` (which takes a list of derivations, not attrsets?), which seems a bit tedious.
