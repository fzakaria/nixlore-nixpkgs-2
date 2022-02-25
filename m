From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara: 4.1.3 -> 4.2.0-rc1
Date: Fri, 25 Feb 2022 06:09:17 +0000
Message-ID: <161127.c1050556245@nixpkgs.nixlore.dev>
In-Reply-To: <161127@nixpkgs.nixlore.dev>
References: <161127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161127#issuecomment-1050556245
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 161127` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python310Packages.karton-autoit-ripper
- python310Packages.karton-config-extractor
- python310Packages.karton-yaramatcher
- python310Packages.malduck
- python310Packages.yara-python
- stacs

  13 packages built:

- apkid
- bash-preexec
- bats
- python39Packages.karton-autoit-ripper
- python39Packages.karton-config-extractor
- python39Packages.karton-yaramatcher
- python39Packages.malduck
- python39Packages.yara-python
- shunit2
- spyre
- volatility3
- yadm
- yara

AFAIK the python310 failures are an unrelated darwin issue
