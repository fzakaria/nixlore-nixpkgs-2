From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofumpt: add tests
Date: Wed, 12 Jan 2022 04:55:58 +0000
Message-ID: <154583.rc782708134@nixpkgs.nixlore.dev>
In-Reply-To: <154583.rc782695304@nixpkgs.nixlore.dev>
References: <154583@nixpkgs.nixlore.dev> <154583.rc782695304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154583#discussion_r782708134
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gofumpt/hello.go b/pkgs/development/tools/gofumpt/hello.go
> @@ -0,0 +1,7 @@
> +package main

I don't feel that strongly about it and I'm not going to insist on changes, I just dislike checking in non-essential code in separate language specific files.

TBH I don't think the package should have this type of test in tree, I'd expect the test will break before the package does. I'd just do a `testVersion` smoke check or similar and leave it at that.
