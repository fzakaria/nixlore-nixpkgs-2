From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] python3Packages.virtualenv: 20.2.1 -> 20.3.1
Date: Tue, 19 Jan 2021 18:42:14 +0000
Message-ID: <109930.c763044277@nixpkgs.nixlore.dev>
In-Reply-To: <109930@nixpkgs.nixlore.dev>
References: <109930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109930#issuecomment-763044277
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem on python 3.7 is that xonsh is not packaged as a module (`pythonPackages.xonsh` does not exist) and is therefore not picked up by the interpreter. I'm not sure if xonsh is supposed to be packaged as a module too.
