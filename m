From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic: cythonize
Date: Thu, 17 Feb 2022 21:48:17 +0000
Message-ID: <160456.c1043486286@nixpkgs.nixlore.dev>
In-Reply-To: <160456@nixpkgs.nixlore.dev>
References: <160456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160456#issuecomment-1043486286
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails on master with
>
> ```
> ERROR: Could not find a version that satisfies the requirement typing-extensions<4.0.0,>=3.10.0; python_version < "3.10" (from typical) (from versions: none)
> ERROR: No matching distribution found for typing-extensions<4.0.0,>=3.10.0; python_version < "3.10"
> builder for '/nix/store/wipqv5zxns8h2kq63crbpbi350grp32m-python3.9-typical-2.8.0.drv' failed with exit code 1
> ```
`typical` fails with Python 3.9, but builds with Python 3.10 on master.
