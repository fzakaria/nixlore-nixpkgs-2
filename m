From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_python3Packages.pip_23.0.1_=E2=86=92_23.1?=
Date: Thu, 29 Jun 2023 10:15:58 +0000
Message-ID: <227364.c1612787304@nixpkgs.nixlore.dev>
In-Reply-To: <227364@nixpkgs.nixlore.dev>
References: <227364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227364#issuecomment-1612787304
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pip 23.1 [removed support](https://github.com/pypa/pip/issues/8559#issuecomment-1257150807) for `setup.py install` which is used to bootstrap pip. We need to find a solution.

The proper way forward is to implement bootstrapping using `build` and `installer`.
- https://github.com/NixOS/nixpkgs/pull/232451
- https://github.com/NixOS/nixpkgs/pull/105714
