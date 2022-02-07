From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch: 1.9.0 -> 1.10.2; python3Packages.torchvision: 0.11.2 -> 0.11.3
Date: Mon, 07 Feb 2022 14:43:31 +0000
Message-ID: <158185.c1031543132@nixpkgs.nixlore.dev>
In-Reply-To: <158185@nixpkgs.nixlore.dev>
References: <158185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158185#issuecomment-1031543132
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux I see:

```
running install tests
Matplotlib created a temporary config/cache directory at /build/matplotlib-sntfeqm6 because the default path (/homeless-shelter/.config/matplotlib) is not a writable directory; it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
```
