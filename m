From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.importApply: init
Date: Thu, 21 Sep 2023 23:09:31 +0000
Message-ID: <230588.c1730470603@nixpkgs.nixlore.dev>
In-Reply-To: <230588@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588#issuecomment-1730470603
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's an anti-pattern to make modules be functions that take parameters. You can generally always declare an option to do the same instead, which then comes with the advantage of merging, type checking, docs, etc.
