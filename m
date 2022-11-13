From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.black: raise ulimit during checkPhase
Date: Sun, 13 Nov 2022 19:54:25 +0000
Message-ID: <200742.c1312807647@nixpkgs.nixlore.dev>
In-Reply-To: <200742@nixpkgs.nixlore.dev>
References: <200742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200742#issuecomment-1312807647
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this isn't getting reviewed because everyone's confused over what problem you're trying to solve. You link to a successful build. Also, in the commit message and PR you refer to it as `pythonPackages.black` - `pythonPackages` is the python 2.7 package set (for which `black` doesn't exist). This should refer to `python3Packages`.
