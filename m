From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: 1.4.9 -> 1.5.4
Date: Wed, 05 Jul 2023 08:51:54 +0000
Message-ID: <241579.c1621318020@nixpkgs.nixlore.dev>
In-Reply-To: <241579@nixpkgs.nixlore.dev>
References: <241579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241579#issuecomment-1621318020
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have to investigate _why_ ofborg doesn't seem to update this package.

The changes look correct, I'll try building and testing the package in the evening.

EDIT: weird, the `yarnSha256` changed even though there was no `yarn.lock` update.
