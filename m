From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fetchgit -> fetchzip (git.kernel.org)
Date: Thu, 15 Jun 2023 12:51:57 +0000
Message-ID: <237920.c1592986656@nixpkgs.nixlore.dev>
In-Reply-To: <237920@nixpkgs.nixlore.dev>
References: <237920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237920#issuecomment-1592986656
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ell and iwd still use fetchgit because git.kernel.org does not provide snapshot links for them. I have contacted [helpdesk@kernel.org](mailto:helpdesk@kernel.org) to ask if this can be fixed.

Update: this is apparently on purpose, so we should continue to use fetchgit for these packages.
