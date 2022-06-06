From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvehound: 1.0.9 -> 1.1.0
Date: Mon, 06 Jun 2022 11:52:55 +0000
Message-ID: <176322.c1147365846@nixpkgs.nixlore.dev>
In-Reply-To: <176322@nixpkgs.nixlore.dev>
References: <176322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176322#issuecomment-1147365846
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is probably worth noting that CVEhound uses `spatch` from Coccinelle. In the version that is currently in nixpkgs there is a bug, see https://github.com/NixOS/nixpkgs/issues/170658

This will not lead to a crash in CVEhound, but some CVEs will not be processed correctly.
