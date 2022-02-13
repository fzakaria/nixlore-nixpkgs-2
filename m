From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lv2: reduce closure
Date: Sun, 13 Feb 2022 21:04:47 +0000
Message-ID: <159875.c1038428125@nixpkgs.nixlore.dev>
In-Reply-To: <159875@nixpkgs.nixlore.dev>
References: <159875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159875#issuecomment-1038428125
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the code, I would expect it to work if we pass the correct `includedir` flag to waf:
> 
> https://github.com/lv2/lv2/blob/6cefc7df1a6158c79d23029df183c09b10b88cad/wscript#L347-L355

We should probably fix this as the `wafHook` level, but that would be a staging commit
