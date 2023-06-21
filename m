From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: statically link against magma
Date: Wed, 21 Jun 2023 19:43:53 +0000
Message-ID: <238465.r1491707379@nixpkgs.nixlore.dev>
In-Reply-To: <238465@nixpkgs.nixlore.dev>
References: <238465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238465#pullrequestreview-1491707379
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

static -> cudaSupport iiuc? in that case can we add an assert
```
assert static -> cudaSupport;
```
or add it to `meta.broken`?
