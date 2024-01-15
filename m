From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Split recursive mkdir with permissions
Date: Mon, 15 Jan 2024 09:19:20 +0000
Message-ID: <236744.c1891647976@nixpkgs.nixlore.dev>
In-Reply-To: <236744@nixpkgs.nixlore.dev>
References: <236744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236744#issuecomment-1891647976
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> ❯ mkdir foo
> ❯ mkdir foo
> mkdir: cannot create directory ‘foo’: File exists
> ❯ mkdir -p foo
> ❯
> ```

Nix builds are reproducible, so there shouldn't be any need for that.
