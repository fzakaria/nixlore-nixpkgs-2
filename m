From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Fri, 17 Feb 2023 13:53:04 +0000
Message-ID: <215330.c1434681818@nixpkgs.nixlore.dev>
In-Reply-To: <215330@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#issuecomment-1434681818
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The imap backend test is moved into pimalaya(in a split lib) not in
> the current himalaya repo anymore, this flag is not required now.

You right, we do not need this flag anymore! But it also means we do not
fully test Himalaya, only the CLI part. Maybe later in another we could
see how to run lib tests.

> By the way, there is a commit help you set up imap test server with
> `.jar` file in Rust, and the `bob.key` absent in the repo, so I can
> not help you complete the imap testcase.

Awesome, thank you! I will check it out whenever I can.
