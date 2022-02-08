From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] easyeffects: 6.1.3 -> 6.2.3
Date: Tue, 08 Feb 2022 16:42:26 +0000
Message-ID: <158626.c1032827724@nixpkgs.nixlore.dev>
In-Reply-To: <158626@nixpkgs.nixlore.dev>
References: <158626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158626#issuecomment-1032827724
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it fails on missing

```
src/meson.build:122:0: ERROR: Dependency "sigc++-3.0" not found, tried pkgconfig
```

(`libsigcxx30` was previously propagated by `glibmm`)
