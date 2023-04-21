From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] kanidm: 1.1.0-alpha.10 -> 1.1.0-alpha.11
Date: Fri, 21 Apr 2023 05:53:22 +0000
Message-ID: <227345.c1517298030@nixpkgs.nixlore.dev>
In-Reply-To: <227345@nixpkgs.nixlore.dev>
References: <227345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227345#issuecomment-1517298030
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly we cannot backport this:
```
error: package `kanidm_unix_int v1.1.0-alpha.11 (/build/source/kanidm_unix_int)` cannot be built because it requires rustc 1.66 or newer, while the currently active rustc version is 1.64.0
```
