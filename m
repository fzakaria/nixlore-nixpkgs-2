From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.6.0 -> 1.6.1
Date: Fri, 02 Dec 2022 04:08:19 +0000
Message-ID: <203918.c1334738506@nixpkgs.nixlore.dev>
In-Reply-To: <203918@nixpkgs.nixlore.dev>
References: <203918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203918#issuecomment-1334738506
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an npm thing, sigh ([ref](https://github.com/npm/pacote/blob/272edc1bac06991fc5f95d06342334bbacfbaa4b/lib/git.js#LL162)).

For now, you can patch out [this dependency](https://github.com/mongodb-js/mongosh/blob/51c067456d3e0127156ef1722a44659151e01a12/package.json#L128), and try again.

I need to mull over how to properly fix this, but patching that out should get it working with no effects to the behavior of the package in the end.

Let me know if anything else comes up -- happy to help.
