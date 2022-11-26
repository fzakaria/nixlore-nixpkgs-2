From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf-linux: tweak make flags to supress build warnings
Date: Sat, 26 Nov 2022 14:51:20 +0000
Message-ID: <202129.c1328059682@nixpkgs.nixlore.dev>
In-Reply-To: <202129@nixpkgs.nixlore.dev>
References: <202129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202129#issuecomment-1328059682
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some noisy warnings like this:
```
msg := $(warning No libzstd found, disables trace compression, please install libzstd-dev[el] and/or set LIBZSTD_DIR);
...
```
Per `Makefile.perf`
```
# Define NO_LIBZSTD if you do not want support of Zstandard based runtime
# trace compression in record mode.
...
```
