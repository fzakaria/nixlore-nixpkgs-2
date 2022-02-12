From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3-server: fix build, use buildPythonApplication
Date: Sat, 12 Feb 2022 17:48:49 +0000
Message-ID: <159321.c1037346315@nixpkgs.nixlore.dev>
In-Reply-To: <159321@nixpkgs.nixlore.dev>
References: <159321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159321#issuecomment-1037346315
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, well it's happening for me on x86_64 now. Might be best to aim this at staging too.

I think they're related issues, but not in a way that targeting staging makes sense. This is currently broken for all platforms, and at least it fixes a build on linux.

```
https://github.com/NixOS/nixpkgs/pull/159321

1 package built:
gns3-server
```
