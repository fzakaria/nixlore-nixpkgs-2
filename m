From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.capstone: fix invalid sourceRoot
Date: Tue, 04 Jan 2022 21:10:52 +0000
Message-ID: <153486.c1005173101@nixpkgs.nixlore.dev>
In-Reply-To: <153486@nixpkgs.nixlore.dev>
References: <153486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153486#issuecomment-1005173101
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be:
```
sourceRoot = "${capstone.src.name}/bindings/python";
```

https://github.com/NixOS/nixpkgs/pull/153386
