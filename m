From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cpython: 3.9.6 -> 3.9.7; 3.8.11 -> 3.8.12; 3.7.11-> 3.7.12; 3.6.14 -> 3.6.15; 3.10.0-rc1 -> 3.10.0
Date: Mon, 13 Sep 2021 17:52:27 +0000
Message-ID: <136254.c918432448@nixpkgs.nixlore.dev>
In-Reply-To: <136254@nixpkgs.nixlore.dev>
References: <136254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136254#issuecomment-918432448
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note 3.6 will be [EOL 2021-12](https://www.python.org/dev/peps/pep-0494/#and-beyond-schedule), and will thus need to be removed for NixOS 21.11.
> 
> I suggest changing the package to something else than `numpy` such as `py` or `setuptools`.

Since python36 is essentially deprecated at this point (no longer being recursed into for derivations), I think it's okay to verify that `requests` still builds, and call it good. Very few people should be using python36 at this point
