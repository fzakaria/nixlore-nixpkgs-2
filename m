From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 0.4.0 -> 0.5.0
Date: Tue, 19 Jan 2021 15:11:43 +0000
Message-ID: <109938.c762905048@nixpkgs.nixlore.dev>
In-Reply-To: <109938@nixpkgs.nixlore.dev>
References: <109938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109938#issuecomment-762905048
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for packaging this.

No problem, glad to

> The dependency on CNI isolation plugin is optional, not a hard dependency,

Would you need to specify `--network host` or `--network none` every `run` for it to work without the new plugin?
Id rather just wait for it to be packaged in cni-plugins or package it separately & add it in
