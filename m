From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: enable support for gobject-introspection
Date: Sat, 25 Jul 2020 08:07:18 +0000
Message-ID: <93799.c663826266@nixpkgs.nixlore.dev>
In-Reply-To: <93799@nixpkgs.nixlore.dev>
References: <93799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93799#issuecomment-663826266
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I have an OSX machine I used to test this:

```console
$ uname -a
Darwin my-macmini 18.7.0 Darwin Kernel Version 18.7.0: Tue Aug 20 16:57:14 PDT 2019; root:xnu-4903.271.2~2/RELEASE_X86_64 x86_64 i386 Macmini8,1 Darwin
$ nix-build -A harfbuzz -A harfbuzzFull
/nix/store/vm9dib0ixwqlbwa08wv3gsywn00bw817-harfbuzz-2.6.7
/nix/store/gnhqlhz91n0v5dczwhwxrnfgmf1i5pyw-harfbuzz-icu-2.6.7
```

I've tested this on Linux as well.
