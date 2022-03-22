From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest: remove `machine` syntax sugar
Date: Tue, 22 Mar 2022 19:18:57 +0000
Message-ID: <165035.rc832542495@nixpkgs.nixlore.dev>
In-Reply-To: <165035.patch.ecbf5ae27a9e@nixpkgs.nixlore.dev>
References: <165035@nixpkgs.nixlore.dev> <165035.patch.ecbf5ae27a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165035#discussion_r832542495
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -29,17 +23,16 @@ import ./make-test-python.nix {
> [...]
>  test (described below). During the test, it will start one or more
> -virtual machines, the configuration of which is described by the
> -attribute `machine` (if you need only one machine in your test) or by
> -the attribute `nodes` (if you need multiple machines). For instance,
> -[`login.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/login.nix)
> -only needs a single machine to test whether users can log in
> +virtual machines, the configuration of which is described by
> +the attribute `nodes` (if you need multiple machines).

```suggestion
virtual machines, the configuration of which are described by
the attribute `nodes`.
```
