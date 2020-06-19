From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] Unbreak zconfig and zodb
Date: Fri, 19 Jun 2020 13:08:10 +0000
Message-ID: <91099.c646626304@nixpkgs.nixlore.dev>
In-Reply-To: <91099@nixpkgs.nixlore.dev>
References: <91099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91099#issuecomment-646626304
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A pythonPackages.zodb
error: manuel-1.10.1 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```

Okay, so I guess I should explicitly disable `zodb` too?
