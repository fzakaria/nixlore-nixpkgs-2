From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix writing to `$HOME` directory
Date: Fri, 29 Apr 2022 14:51:12 +0000
Message-ID: <170892.c1113413542@nixpkgs.nixlore.dev>
In-Reply-To: <170892@nixpkgs.nixlore.dev>
References: <170892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170892#issuecomment-1113413542
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you use `HOME=$(mktemp -d)` instead?  Most packages do it that way, would be nice to maintain consistency.
