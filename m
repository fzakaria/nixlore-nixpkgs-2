From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname --fqdn broken when enableIPv6 = false
Date: Tue, 07 Mar 2023 12:09:51 +0000
Message-ID: <196934.c1458061271@nixpkgs.nixlore.dev>
In-Reply-To: <196934@nixpkgs.nixlore.dev>
References: <196934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196934#issuecomment-1458061271
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also encountered this issue, with the same reproduction and issues as @e1mo.

Any idea how to resolve this? I particularly need to be able to set `domain` for containers using `containers.<name>`...
