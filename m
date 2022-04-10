From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmoji has started taking forever to build.
Date: Sun, 10 Apr 2022 00:18:46 +0000
Message-ID: <167869.c1094147035@nixpkgs.nixlore.dev>
In-Reply-To: <167869@nixpkgs.nixlore.dev>
References: <167869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167869#issuecomment-1094147035
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried diffing the logs but they are basically completely different once `scfbuild` starts. In case they are helpful to anyone here are the builds before and after that commit. (The after obviously cuts off after the "infinite loop").

[before.log](https://github.com/NixOS/nixpkgs/files/8457969/before.log)
[after.log](https://github.com/NixOS/nixpkgs/files/8457970/after.log)
