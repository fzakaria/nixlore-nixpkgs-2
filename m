From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfd: add libintl dependency for darwin.
Date: Mon, 20 Sep 2021 13:31:42 +0000
Message-ID: <138545.c922931260@nixpkgs.nixlore.dev>
In-Reply-To: <138545@nixpkgs.nixlore.dev>
References: <138545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138545#issuecomment-922931260
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  # On non-GNU systems we need GNU Gettext for libintl.
  libintl = if stdenv.hostPlatform.libc != "glibc" then gettext else null;
```
