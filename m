From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_appstream:_0.14.4_=E2=86=92_0.15.2?=
Date: Fri, 25 Feb 2022 14:43:39 +0000
Message-ID: <161837.c1050913588@nixpkgs.nixlore.dev>
In-Reply-To: <161837@nixpkgs.nixlore.dev>
References: <161837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161837#issuecomment-1050913588
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That can be typically handled using

```meson
cc = meson.get_compiler('c')
vflag = cc.get_supported_link_arguments([vflag])
```

see e.g.:

https://github.com/GNOME/gcab/blob/14961b201e5daa34a250eddb06fe3fee011d6b20/libgcab/meson.build#L53
