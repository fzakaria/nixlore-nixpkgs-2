From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gore: init at 0.5.0
Date: Mon, 08 Jun 2020 03:10:52 +0000
Message-ID: <89722.r425893248@nixpkgs.nixlore.dev>
In-Reply-To: <89722@nixpkgs.nixlore.dev>
References: <89722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89722#pullrequestreview-425893248
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

```
[matt@servnerr-3:~/src/nixpkgs]$ nix-build -A gore
these derivations will be built:
  /nix/store/8fx4z2iwfq4pr0nprfs788ikygdfh3fr-source.drv
  /nix/store/84srx8cgqm1pr65hqznjm2bcwxnhd7s5-gore-0.5.0-go-modules.drv
  /nix/store/hgk94nkgcqf8hka49qc9pn8iknx8h3rq-gore-0.5.0.drv
...
shrinking /nix/store/mvhpg8553mgvvpsvvn6nsd86n6rsczbb-gore-0.5.0/bin/gore
strip is /nix/store/0x8pbk0578knfpxf9gbl0lhmpynh2947-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mvhpg8553mgvvpsvvn6nsd86n6rsczbb-gore-0.5.0/bin
patching script interpreter paths in /nix/store/mvhpg8553mgvvpsvvn6nsd86n6rsczbb-gore-0.5.0
checking for references to /build/ in /nix/store/mvhpg8553mgvvpsvvn6nsd86n6rsczbb-gore-0.5.0...
/nix/store/mvhpg8553mgvvpsvvn6nsd86n6rsczbb-gore-0.5.0

[matt@servnerr-3:~/src/nixpkgs]$ ./result/bin/gore
gore> :import fmt
gore> fmt.Println("hello world")
hello world
12
nil
```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>
