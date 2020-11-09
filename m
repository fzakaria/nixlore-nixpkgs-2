From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Mon, 09 Nov 2020 10:08:00 +0000
Message-ID: <101933.c723910538@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-723910538
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That success was on NixOS. On a CentOS machine where I don't have root, I can't build the julia_15 derivation.

Unsandboxed systems are not officially supported for as far as I know. Hence I think it shouldn't block this PR. I've many times encountered such weird issues in user's reports which seem like fundamental issues in building any package.
