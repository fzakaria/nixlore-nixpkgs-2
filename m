From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DVC 2.9.3 has a bug in the dvc daemon patch
Date: Thu, 17 Mar 2022 10:43:39 +0000
Message-ID: <157998.c1070777135@nixpkgs.nixlore.dev>
In-Reply-To: <157998@nixpkgs.nixlore.dev>
References: <157998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157998#issuecomment-1070777135
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a bit of a chain to get it working again. The next `staging` merge will bring us a step closer as `gpgme` will get support for Python 3.10 and will allow us to update `scmrepo`.

Unfortunately, it can't be fixed in `staging` at the moment because `gfortran` has issues.
