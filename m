From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Thu, 24 Jun 2021 07:58:09 +0000
Message-ID: <127922.c867425616@nixpkgs.nixlore.dev>
In-Reply-To: <127922@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#issuecomment-867425616
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, don't do that. That way you'd try to merge staging into master and ping pretty much *all* codeowners.

Just change the base (or target) branch in the GH UI. You only need to rebase if there's a merge conflict between your branch and staging; *after* you changed the target branch that is.
