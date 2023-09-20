From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo-rs tracking issue
Date: Wed, 20 Sep 2023 13:49:05 +0000
Message-ID: <253465.c1727773654@nixpkgs.nixlore.dev>
In-Reply-To: <253465@nixpkgs.nixlore.dev>
References: <253465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253465#issuecomment-1727773654
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another minor difference: It looks like sudo-rs does not support wildcards in arguments, opting to interpret them as literal wildcards instead

According to https://github.com/memorysafety/sudo-rs/issues/333 it still works in the config, where it's necesarry.

In the shell, resolving wildcards should be the shell's responsibility. Bash will likely already do it for you if you un-quote the argument.
