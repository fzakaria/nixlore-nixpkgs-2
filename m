From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldb: copy cross fix from tevent
Date: Thu, 02 Mar 2023 22:42:37 +0000
Message-ID: <217341.c1452663232@nixpkgs.nixlore.dev>
In-Reply-To: <217341@nixpkgs.nixlore.dev>
References: <217341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217341#issuecomment-1452663232
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we backport this? `pkgsCross.armv7l-hf-multiplatform.zfs` is now failing on `release-22.11` without this patch (because it indirectly depends on `ldb`, to clarify).
