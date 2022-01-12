From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofumpt: add tests
Date: Wed, 12 Jan 2022 16:22:56 +0000
Message-ID: <154583.rc783236047@nixpkgs.nixlore.dev>
In-Reply-To: <154583.rc782695304@nixpkgs.nixlore.dev>
References: <154583@nixpkgs.nixlore.dev> <154583.rc782695304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154583#discussion_r783236047
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gofumpt/hello.go b/pkgs/development/tools/gofumpt/hello.go
> @@ -0,0 +1,7 @@
> +package main

I figured it'd be less of a test but more of making the life of the reviewer easier. When I reviewed the update, I had to find some go repo (of course I couldn't think of one immediately, as it goes :)), clone it and then run it.

I don't think that the go formatting standards will be changing any time soon, especially with such simple code.
