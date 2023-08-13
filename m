From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nifi: 1.22.0 -> 1.23.0
Date: Sun, 13 Aug 2023 11:12:58 +0000
Message-ID: <248702.c1676323781@nixpkgs.nixlore.dev>
In-Reply-To: <248702@nixpkgs.nixlore.dev>
References: <248702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248702#issuecomment-1676323781
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should have

```
sourceProvenance = with sourceTypes; [ binaryBytecode ];
```
