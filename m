From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: support cross-compilation
Date: Mon, 11 Oct 2021 19:05:50 +0000
Message-ID: <140882.c940368889@nixpkgs.nixlore.dev>
In-Reply-To: <140882@nixpkgs.nixlore.dev>
References: <140882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140882#issuecomment-940368889
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled strictDeps and remove ExtUtilsMakeMaker, since it doesn't affect the output (tested some different variations with `__contentAddressed = true`). Now deps should be in a better place.
