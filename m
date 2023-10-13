From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check: fix compilation on cross-compiled musl
Date: Fri, 13 Oct 2023 18:59:28 +0000
Message-ID: <260675.c1762045252@nixpkgs.nixlore.dev>
In-Reply-To: <260675@nixpkgs.nixlore.dev>
References: <260675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260675#issuecomment-1762045252
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't appear to be related to musl, building `pkgMusl.check` shows that it is detected as compliant:

```console
❯ nom build .#pkgsMusl.check -L --keep-going
check> checking whether vsnprintf is C99 compliant... yes
check> checking whether snprintf is C99 compliant... yes
```
