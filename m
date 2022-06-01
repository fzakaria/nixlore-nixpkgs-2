From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate modules docs to markdown
Date: Wed, 01 Jun 2022 10:25:21 +0000
Message-ID: <175586.c1143418932@nixpkgs.nixlore.dev>
In-Reply-To: <175586@nixpkgs.nixlore.dev>
References: <175586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175586#issuecomment-1143418932
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would keep it simple and just automatically convert all `description` strings to Markdown in one commit, so without introducing `docMD`, and drop support for Docbook descriptions immediately. That way we don't need pandoc in the system closure.

P.S. https://github.com/NixOS/nix/pull/6583 already assumes that option descriptions are in markdown. Supporting other markup languages would just make life more complicated.
