From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_julia-mono:_0.022_=E2=86=92_0.027?=
Date: Thu, 04 Mar 2021 02:53:35 +0000
Message-ID: <104477.c790247422@nixpkgs.nixlore.dev>
In-Reply-To: <104477@nixpkgs.nixlore.dev>
References: <104477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104477#issuecomment-790247422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #114627 Is the latest. Honestly I'm still really unsure why I can't run `nix-prefetch-url` to test this. The only thing I _understand_ how to do is put in a fake SHA and let the build system tell me what it was supposed to be.

You can use nix-update to update it properly. You can't use nix-prefetch-url because fetchzip unpacks the archive IIRC.
