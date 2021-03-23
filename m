From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.loguru: unbreak
Date: Tue, 23 Mar 2021 21:41:57 +0000
Message-ID: <117381.c805285139@nixpkgs.nixlore.dev>
In-Reply-To: <117381@nixpkgs.nixlore.dev>
References: <117381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117381#issuecomment-805285139
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should set `disable = isPy27 || pythonAtLeast "3.9"`.
