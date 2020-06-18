From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: execute a single lego command
Date: Thu, 18 Jun 2020 15:16:47 +0000
Message-ID: <91042.c646088528@nixpkgs.nixlore.dev>
In-Reply-To: <91042@nixpkgs.nixlore.dev>
References: <91042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91042#issuecomment-646088528
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall this change looks great. Thank you very much!

I must say though that I am not a fan of my own work here.

We are introducing new dependencies on `openssl` and `perl` to fix a little something that should logically be done in lego ([#216](https://github.com/go-acme/lego/issues/216), [#290](https://github.com/go-acme/lego/issues/290), [#693](https://github.com/go-acme/lego/issues/693)). 4 years and 3 issues later, that does not seem to be a priority for lego to fix this.

@m1cr0man: you [introduced](https://github.com/NixOS/nixpkgs/commit/1e3607d331a650e958b48e0c6a9231e68dd023f8) the change to Lego. Was Lego the only choice for what we need in NixOS?
