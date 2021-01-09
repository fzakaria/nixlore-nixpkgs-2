From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/boot: Specify the type for tmpfs mounts
Date: Sat, 09 Jan 2021 15:52:07 +0000
Message-ID: <108860.c757325982@nixpkgs.nixlore.dev>
In-Reply-To: <108860@nixpkgs.nixlore.dev>
References: <108860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108860#issuecomment-757325982
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you able to come up with a test configuration that fails currently? I've tried enable `boot.tmpOnTmpfs = true;` but that still succeeds without this change. This bug should not occure again and thus we should have a test for this very commonly used option.
