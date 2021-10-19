From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.15.1 -> 1.15.2
Date: Tue, 19 Oct 2021 11:19:31 +0000
Message-ID: <142201.c946624043@nixpkgs.nixlore.dev>
In-Reply-To: <142201@nixpkgs.nixlore.dev>
References: <142201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142201#issuecomment-946624043
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 This keeps happening

I think it's caused by it hitting the cache and not actually building it

```
error: build log of '/nix/store/20bzpw186f5rmfcydlpv0ibsjd2jg8r7-deno-1.15.2.drv' is not available
error: build log of '/nix/store/1ndscmqz0rsq1kxxs5agxx212d6hfird-deno-1.15.2' is not available
```
