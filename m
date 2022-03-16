From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TEST PLEASE IGNORE: test ofborg bsd labelling
Date: Wed, 16 Mar 2022 23:46:30 +0000
Message-ID: <164504.c1069750815@nixpkgs.nixlore.dev>
In-Reply-To: <164504@nixpkgs.nixlore.dev>
References: <164504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164504#issuecomment-1069750815
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we might be able to use this workaround:

https://github.com/actions/labeler/issues/112#issuecomment-1000491676

(specifically: setting `sync-labels` to the empty YAML string `''`)

WDYT?
