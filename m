From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/asf: fix home directory permissions, for real
Date: Sat, 04 Jun 2022 15:28:28 +0000
Message-ID: <176133.c1146634753@nixpkgs.nixlore.dev>
In-Reply-To: <176133@nixpkgs.nixlore.dev>
References: <176133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176133#issuecomment-1146634753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that what reverting the commit fixes?

No, the reverted commit was actually a noop.

The error you got was probably caused by not setting the default correct and not actually testing the default locally.

If we break something we should try to fix it but I don't think that after this PR anything is broken.
