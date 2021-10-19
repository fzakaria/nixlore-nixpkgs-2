From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/loki module lacks a deterministic uid/gid setting
Date: Tue, 19 Oct 2021 10:42:38 +0000
Message-ID: <141687.c946598917@nixpkgs.nixlore.dev>
In-Reply-To: <141687@nixpkgs.nixlore.dev>
References: <141687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141687#issuecomment-946598917
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We specifically recommend not setting a deterministic `uid` and `gid` on purpose: https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md

If you have a reason specific to your setup that requires a deterministic `uid` and `gid` you should modify your own configuration to do so.

If this is an oversight in the module and this software **should** be run as a user with a predetermined `uid` and `gid` please explain why and we can create a PR to fix it up.

Thank you!
