From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofumpt: add tests
Date: Wed, 12 Jan 2022 04:15:26 +0000
Message-ID: <154583.rc782696802@nixpkgs.nixlore.dev>
In-Reply-To: <154583.rc782695304@nixpkgs.nixlore.dev>
References: <154583@nixpkgs.nixlore.dev> <154583.rc782695304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154583#discussion_r782696802
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gofumpt/hello.go b/pkgs/development/tools/gofumpt/hello.go
> @@ -0,0 +1,7 @@
> +package main

I have a strong hatred against multiline strings in shell, and to be honest I struggled a lot with the first, unformatted, heredoc... 

Now do the same but in a `test(1)` invocation? - didn't feel like it. I've also never seen multiple line `test` code, it doesn't feel right :>
