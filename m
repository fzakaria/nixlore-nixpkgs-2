From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Replace package without rebuilding world
Date: Sat, 07 Aug 2021 10:02:33 +0000
Message-ID: <132749.c894633787@nixpkgs.nixlore.dev>
In-Reply-To: <132749@nixpkgs.nixlore.dev>
References: <132749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132749#issuecomment-894633787
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's say I want to apply a patch to the Python interpreter - but I don't want packages depending on Python to be rebuilt.

Do you want all the packages that depend on Python to use your patched version of the Python interpreter, but don't want them to rebuild? Or just use the patched Python interpreter and keep other packages unchanged?
