From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fend: 0.1.10 -> 0.1.11
Date: Mon, 30 Nov 2020 21:15:28 +0000
Message-ID: <105482.c736060749@nixpkgs.nixlore.dev>
In-Reply-To: <105482@nixpkgs.nixlore.dev>
References: <105482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105482#issuecomment-736060749
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested:
```
$ hub pr checkout 105482
$ nix-build -A fend -o fend-0.1.11
/nix/store/kgbrkzdx0a4d4qq6rr0br214zqwchchw-fend-0.1.11

$ ./fend-0.1.11/bin/fend
> version
0.1.11
> 1000MiB to MB
1048.576 MB
> !debug 1
1 (unitless) (base 10, auto)
> quit

$ ./fend-0.1.11/bin/fend --version
0.1.11
```
