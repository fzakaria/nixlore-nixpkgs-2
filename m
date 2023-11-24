From: "merura" <merura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord,mailspring: mark as insecure (CVE-2023-4863)
Date: Fri, 24 Nov 2023 12:39:03 +0000
Message-ID: <258217.c1825620375@nixpkgs.nixlore.dev>
In-Reply-To: <258217@nixpkgs.nixlore.dev>
References: <258217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258217#issuecomment-1825620375
X-GitHub-Login: merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @delroth, thanks for your hard work!
Looks like they bumped electron version: `"electron": "22.3.26",` by https://github.com/Foundry376/Mailspring/pull/2444
As I see in [CVE-2023-4863](https://github.com/advisories/GHSA-j7hp-h8jx-5ppr), only >= 22.0.0, < 22.3.24 are insecure
