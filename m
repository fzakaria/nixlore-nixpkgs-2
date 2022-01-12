From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofumpt: add tests
Date: Wed, 12 Jan 2022 04:09:40 +0000
Message-ID: <154583.rc782695304@nixpkgs.nixlore.dev>
In-Reply-To: <154583.patch.c3a449f46e3e@nixpkgs.nixlore.dev>
References: <154583@nixpkgs.nixlore.dev> <154583.patch.c3a449f46e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154583#discussion_r782695304
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gofumpt/hello.go b/pkgs/development/tools/gofumpt/hello.go
> @@ -0,0 +1,7 @@
> +package main

Does this need to be checked in? Can it be inlined in the test?
