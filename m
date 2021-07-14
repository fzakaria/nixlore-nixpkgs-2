From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XEmbed tray icons on MATE became broken
Date: Wed, 14 Jul 2021 21:04:16 +0000
Message-ID: <122053.c880208732@nixpkgs.nixlore.dev>
In-Reply-To: <122053@nixpkgs.nixlore.dev>
References: <122053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122053#issuecomment-880208732
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any progress?

No progress. It seems that this issue was introduced by some dependence package committed just after the update of mate. But I could not isolate it, as there are too many commits and I am not an expert with git.

Here https://github.com/NixOS/nixpkgs/issues/122053#issuecomment-841657290 I have found a git revision without the issue on Apr 25, and another with the issue on Apr 26, both after the mate update.

It seems that upstream could not reproduce the issue.
