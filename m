From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add git-jump to PATH
Date: Wed, 11 May 2022 19:38:39 +0000
Message-ID: <172091.r969901845@nixpkgs.nixlore.dev>
In-Reply-To: <172091@nixpkgs.nixlore.dev>
References: <172091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172091#pullrequestreview-969901845
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

IMO we should figure out a better approach for this. There are quite a few contributed tools (https://github.com/git/git/tree/master/contrib) and they shouldn't really be part of the official Git package. Might be best to add a `git-contrib` package (either with all tools in one package or as an attrset and packages like `git-contrib.git-jump`).

Edit: Looks like we're already shipping quite a few of the contributed tools. That isn't ideal to begin with... :o
