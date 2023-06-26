From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel/common-config: support DFS radiations for ath(9|10)k drivers
Date: Mon, 26 Jun 2023 09:52:14 +0000
Message-ID: <239780.c1607111144@nixpkgs.nixlore.dev>
In-Reply-To: <239780@nixpkgs.nixlore.dev>
References: <239780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239780#issuecomment-1607111144
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should I add them as `m` in this PR?
> 
> I'm not sure, since the kernel did build for you it would seem that those already get set somewhere, I just couldn't figure out where. But they are required dependencies...

I assume this is the magic which answers questions of the kernel and sets automatically dependencies for us. (the peeeeerl script)
