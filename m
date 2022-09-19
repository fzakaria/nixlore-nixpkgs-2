From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: c++ not working in mkShell with spaces in paths
Date: Mon, 19 Sep 2022 01:04:07 +0000
Message-ID: <177952.c1250436162@nixpkgs.nixlore.dev>
In-Reply-To: <177952@nixpkgs.nixlore.dev>
References: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952#issuecomment-1250436162
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is fixed:
```
$ nix --version
nix (Nix) 2.8.1
$ nix develop
error: 'file:///home/Et7f3/programanodin/yes space' is not a valid URL
```
? Or you can update the scenario.
