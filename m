From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: 6.26.08 -> 6.26.10; add xrootd support and workaround
Date: Sat, 17 Dec 2022 23:55:08 +0000
Message-ID: <205394.c1356506478@nixpkgs.nixlore.dev>
In-Reply-To: <205394@nixpkgs.nixlore.dev>
References: <205394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205394#issuecomment-1356506478
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is odd:

> /nix/store/cwivsnh1p591x7yydynrz0xc1zcq54p3-binutils-2.39/bin/ld: /nix/store/alp33wf3d30qpnw98r92xw8qwv7jj6lb-root-6.26.10/lib/libTree.so: undefined reference to \`std::__istream_extract(std::istream&, char*, long)@GLIBCXX_3.4.29'
> /nix/store/cwivsnh1p591x7yydynrz0xc1zcq54p3-binutils-2.39/bin/ld: /nix/store/alp33wf3d30qpnw98r92xw8qwv7jj6lb-root-6.26.10/lib/libCore.so: undefined reference to \`std::__throw_bad_array_new_length()@GLIBCXX_3.4.29'

**edit:** that's on aarch64-linux
