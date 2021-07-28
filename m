From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the -a param to the docs
Date: Wed, 28 Jul 2021 17:27:52 +0000
Message-ID: <126001.c888487816@nixpkgs.nixlore.dev>
In-Reply-To: <126001@nixpkgs.nixlore.dev>
References: <126001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126001#issuecomment-888487816
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shared-mime-info contains binary files as part of the test suite. Before updating it altogether in #126050 I first tried backporting [the PR I wanted](https://gitlab.freedesktop.org/xdg/shared-mime-info/-/merge_requests/72). That PR also altered the test suite so it added binary files. I wondered for hours how I could get the patch file into a format that nix would accept, as it didn't like git formatted patches until I discovered the `-a` option. git supports this out of the box so I feel that the recommended command from the docs supporting binary files out of the box would be good as well.
