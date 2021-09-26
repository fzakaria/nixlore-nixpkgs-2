From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go_1_17 cannot build with -race
Date: Sun, 26 Sep 2021 05:39:44 +0000
Message-ID: <139496.c927236728@nixpkgs.nixlore.dev>
In-Reply-To: <139496@nixpkgs.nixlore.dev>
References: <139496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139496#issuecomment-927236728
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually your example (go-kdl) also seems to work for me:

```
[nix-shell:~/git/ssh-to-age/cmd/ssh-to-age/go-kdl]$ go test -race .
ok      github.com/danderson/go-kdl     (cached)
```

This is my go binary:

```
$ nix-store -r /nix/store/lkwdz4w2nj67fgld7blna578hakr049b-go-1.17.1
```

I am on nixpkgs unstable. So maybe an issue in the released version only?
