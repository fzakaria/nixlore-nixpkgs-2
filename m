From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for plugins on darwin
Date: Mon, 10 Jul 2023 17:07:06 +0000
Message-ID: <242562.c1629373094@nixpkgs.nixlore.dev>
In-Reply-To: <242562@nixpkgs.nixlore.dev>
References: <242562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242562#issuecomment-1629373094
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that needs to be done, before (from my side) this could be merged: Please squash all commits into one with a commit message like `jetbrains: add plugins support for darwin` or `jetbrains: fix plugin support for darwin`.

Also I think the plugin updates (d1fecc3c9d65d55dc81c8aaa217ca9354da084f0, 0af0af96a51c3a444d02bdb198148d62f878fadf and a part of c05db562799477fc45421ce713f3a33b914b9416) shouldn't be included in this PR, as they'll be adressed in #242493 and might cause strange merge conflicts then
