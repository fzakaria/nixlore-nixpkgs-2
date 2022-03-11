From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara: 4.2.0-rc1 -> 4.2.0
Date: Fri, 11 Mar 2022 01:00:35 +0000
Message-ID: <163620.c1064666680@nixpkgs.nixlore.dev>
In-Reply-To: <163620@nixpkgs.nixlore.dev>
References: <163620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163620#issuecomment-1064666680
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 163620` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python310Packages.karton-autoit-ripper
- python310Packages.karton-config-extractor
- python310Packages.karton-yaramatcher
- python310Packages.malduck
- python310Packages.yara-python

  15 packages built:

- apkid
- bash-preexec
- bats
- pdf2odt
- python39Packages.karton-autoit-ripper
- python39Packages.karton-config-extractor
- python39Packages.karton-yaramatcher
- python39Packages.malduck
- python39Packages.yara-python
- shunit2
- spyre
- stacs
- volatility3
- yadm
- yara

The python310 failures here, as far as I know, are due to an ongoing issue with 3.10 on macOS.
