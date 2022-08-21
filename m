From: "thyol" <thyol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: update
Date: Sun, 21 Aug 2022 10:35:53 +0000
Message-ID: <186976.c1221519105@nixpkgs.nixlore.dev>
In-Reply-To: <186976@nixpkgs.nixlore.dev>
References: <186976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186976#issuecomment-1221519105
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Goland, works.

Datagrip, starts, but has at least one bug, that is not present in stable.
On 'Test Connection' to a PostgreSQL Database, this error occurs:
```
Driver class 'java.lang.constant.Constable' not found.
```

Driver Version 42.4.0 automatically downloaded by datagrip. I also tested 42.2.2, same error.
With a sqlite database this error doesn't occur.
