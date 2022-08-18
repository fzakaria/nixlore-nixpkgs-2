From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythia: add fixDarwinDylibNames
Date: Thu, 18 Aug 2022 23:20:57 +0000
Message-ID: <187356.c1220069994@nixpkgs.nixlore.dev>
In-Reply-To: <187356@nixpkgs.nixlore.dev>
References: <187356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187356#issuecomment-1220069994
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW there is a .so file in `lib`:

```
$ ls -l results/pythia/lib/
total 31380
-r--r--r-- 1 smancill admin 19839672 Dec 31  1969 libpythia8.a
-r-xr-xr-x 1 smancill admin 12236952 Dec 31  1969 libpythia8.dylib
-r-xr-xr-x 1 smancill admin    51008 Dec 31  1969 libpythia8lhapdf6.so
```
