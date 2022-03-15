From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit: Fix python bindings
Date: Tue, 15 Mar 2022 09:02:07 +0000
Message-ID: <123342.c1067726675@nixpkgs.nixlore.dev>
In-Reply-To: <123342@nixpkgs.nixlore.dev>
References: <123342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123342#issuecomment-1067726675
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke build of `pkgsStatic.audit` with
```
configure: error: no suitable Python interpreter found
```
and consequently other static packages [like `nixStatic`](https://hydra.nixos.org/build/169162934).
