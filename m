From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] autoPatchelfHook: optimize performance; better error handling
Date: Sun, 13 Dec 2020 07:22:28 +0000
Message-ID: <101142.c743966449@nixpkgs.nixlore.dev>
In-Reply-To: <101142@nixpkgs.nixlore.dev>
References: <101142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101142#issuecomment-743966449
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So question is why this fails:

```
$ ldd ./mksdcard | sed -n -e 's/^[\t ]*\([^ ]\+\) => not found.*/\1/p'
```
