From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-iam-authenticator: 0.4.0 -> 0.5.2
Date: Mon, 11 Jan 2021 13:29:45 +0000
Message-ID: <109015.c757951661@nixpkgs.nixlore.dev>
In-Reply-To: <109015@nixpkgs.nixlore.dev>
References: <109015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109015#issuecomment-757951661
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did not invest much time into this for now:

```console
builder for '/nix/store/d8haqdf4av9dg4wjpz0lzapz9zs61yn1-aws-iam-authenticator-0.5.2.drv' failed with exit code 1; last 10 log lines:
          /nix/store/v76kr0rbcghcc6vx70k6xdd2ifqid98c-go-1.15.6/share/go/src/sigs.k8s.io/aws-iam-authenticator/pkg/mapper (from $GOROOT)
         /build/go/src/sigs.k8s.io/aws-iam-authenticator/pkg/mapper (from $GOPATH)
  go/src/github.com/kubernetes-sigs/aws-iam-authenticator/cmd/aws-iam-authenticator/server.go:26:2: cannot find package "sigs.k8s.io/aws-iam-authenticator/pkg/server" in any of:
    /build/go/src/github.com/kubernetes-sigs/aws-iam-authenticator/vendor/sigs.k8s.io/aws-iam-authenticator/pkg/server (vendor tree)
       /nix/store/v76kr0rbcghcc6vx70k6xdd2ifqid98c-go-1.15.6/share/go/src/sigs.k8s.io/aws-iam-authenticator/pkg/server (from $GOROOT)
         /build/go/src/sigs.k8s.io/aws-iam-authenticator/pkg/server (from $GOPATH)
  go/src/github.com/kubernetes-sigs/aws-iam-authenticator/cmd/aws-iam-authenticator/token.go:23:2: cannot find package "sigs.k8s.io/aws-iam-authenticator/pkg/token" in any of:
      /build/go/src/github.com/kubernetes-sigs/aws-iam-authenticator/vendor/sigs.k8s.io/aws-iam-authenticator/pkg/token (vendor tree)
        /nix/store/v76kr0rbcghcc6vx70k6xdd2ifqid98c-go-1.15.6/share/go/src/sigs.k8s.io/aws-iam-authenticator/pkg/token (from $GOROOT)
          /build/go/src/sigs.k8s.io/aws-iam-authenticator/pkg/token (from $GOPATH)
cannot build derivation '/nix/store/2a4h1nhn2baf4qijrmsy644qc159gw3g-env.drv': 1 dependencies couldn't be built
```

will get back.
