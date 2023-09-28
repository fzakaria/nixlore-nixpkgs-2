From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pysideShiboken
Date: Thu, 28 Sep 2023 13:48:57 +0000
Message-ID: <250106.c1739242966@nixpkgs.nixlore.dev>
In-Reply-To: <250106@nixpkgs.nixlore.dev>
References: <250106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250106#issuecomment-1739242966
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cd nixpkgs
$ git checkout master
$ git pull
$ nix-build -A python311Packages.pysideTools
error: attribute 'pysideTools' in selection path 'python311Packages.pysideTools' not found
$ nix-build -A python311Packages.pysideShiboken
error: attribute 'pysideShiboken' in selection path 'python311Packages.pysideShiboken' not found
```

Please provide a reproducer.
