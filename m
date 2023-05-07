From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.deprecated: build offline documentation
Date: Sun, 07 May 2023 22:10:42 +0000
Message-ID: <208963.c1537551570@nixpkgs.nixlore.dev>
In-Reply-To: <208963@nixpkgs.nixlore.dev>
References: <208963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208963#issuecomment-1537551570
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, according to git-bisect first commit with broken `flit` is 3d2bdd0788d7fa05883cafc1f8c2ab29527ef4f1. I could have grepped error message, but oh well. @zimbatm What is the plan? Just disable tests on flit?
