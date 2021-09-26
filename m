From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go_1_17 cannot build with -race
Date: Sun, 26 Sep 2021 05:36:29 +0000
Message-ID: <139496.c927236142@nixpkgs.nixlore.dev>
In-Reply-To: <139496@nixpkgs.nixlore.dev>
References: <139496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139496#issuecomment-927236142
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pure go packages seems to work:

```
$ nix-shell -p go_1_17
this path will be fetched (96.62 MiB download, 428.48 MiB unpacked):
  /nix/store/lkwdz4w2nj67fgld7blna578hakr049b-go-1.17.1
copying path '/nix/store/lkwdz4w2nj67fgld7blna578hakr049b-go-1.17.1' from 'https://cache.nixos.org'...

[nix-shell:~/git/ssh-to-age/cmd/ssh-to-age]$  go test -race .
ok      github.com/Mic92/ssh-to-age/cmd/ssh-to-age      0.031s

[nix-shell:~/git/ssh-to-age/cmd/ssh-to-age]$ which go
/nix/store/lkwdz4w2nj67fgld7blna578hakr049b-go-1.17.1/bin/go
```
