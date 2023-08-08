From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frappe-bench: init at 5.16.1
Date: Tue, 08 Aug 2023 10:51:18 +0000
Message-ID: <214800.c1669385978@nixpkgs.nixlore.dev>
In-Reply-To: <214800@nixpkgs.nixlore.dev>
References: <214800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214800#issuecomment-1669385978
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@s1341 I'm extensively probing and testing packaging of frappe at the moment, all but ~5 unit tests are working by now. Once ready, I'll resubmit the full packaging.

Unfortunately, the latest frappe version requires quite some python package overrides and updades (e.g. pydantic v2). Some of them trigger hefty rebuilds, some of them already landed in staging.

I'll publish an initial version for review at `blaggacao/frappix`
