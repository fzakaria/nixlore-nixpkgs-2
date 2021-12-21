From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graph-tool: 2.32 -> 2.43
Date: Tue, 21 Dec 2021 20:45:54 +0000
Message-ID: <151638.c999082901@nixpkgs.nixlore.dev>
In-Reply-To: <151638@nixpkgs.nixlore.dev>
References: <151638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151638#issuecomment-999082901
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some dependencies such as `boost` and `cgal` should be moved from `propagatedBuildInputs` to `buildInputs`, but I'm too lazy to do and test that right now.
