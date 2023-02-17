From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 17:07:13 +0000
Message-ID: <213871.c1434940455@nixpkgs.nixlore.dev>
In-Reply-To: <213871@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#issuecomment-1434940455
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ofborg failed](https://gist.github.com/GrahamcOfBorg/ab11832b32a480260805a911de7887ab) with
```
error: reading from file: Connection reset by peer

       … while evaluating the attribute 'src' of the derivation 'python3.10-sphinxcontrib-devhelp-1.0.2'
```
which doesn't look like a problem in this PR!
