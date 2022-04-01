From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: module options to modify entry classes
Date: Fri, 01 Apr 2022 07:11:11 +0000
Message-ID: <161272.c1085517796@nixpkgs.nixlore.dev>
In-Reply-To: <161272@nixpkgs.nixlore.dev>
References: <161272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161272#issuecomment-1085517796
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am more concerned about the `aarch64-linux` tests failure. The diff looks fine to me, and also code-wise.

If someone can reproduce the `aarch64-linux` error on `master`, this would mean the error is not introduced in this PR.

Anyway, let's run the test again.

@ofborg test grub
