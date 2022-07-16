From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: fix hardcoded version
Date: Sat, 16 Jul 2022 10:28:54 +0000
Message-ID: <181708.c1186146004@nixpkgs.nixlore.dev>
In-Reply-To: <181708@nixpkgs.nixlore.dev>
References: <181708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181708#issuecomment-1186146004
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean by library versioning, but to me it sounds more like this part
```
BZIP2_LT_CURRENT=1
```
and corresponding SONAME-based symlink called `libbz2.so.1`
