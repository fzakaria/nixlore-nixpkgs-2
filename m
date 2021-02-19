From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python36: 3.6.12 -> 3.6.13; python37: 3.7.9 -> 3.7.10; python27/38/39/310: fix CVE-2021-3177
Date: Fri, 19 Feb 2021 08:34:34 +0000
Message-ID: <113659.c781922029@nixpkgs.nixlore.dev>
In-Reply-To: <113659@nixpkgs.nixlore.dev>
References: <113659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113659#issuecomment-781922029
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to check your installation:

```bash
[nix-shell:~]$ python
Python 3.8.7 (default, Dec 21 2020, 17:18:55) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ctypes
>>> ctypes.c_double.from_param(1e300)
*** buffer overflow detected ***: terminated
Aborted (core dumped
```
