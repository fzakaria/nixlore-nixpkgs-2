From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgproxy: 3.9.0 -> 3.13.0
Date: Sun, 06 Nov 2022 07:57:24 +0000
Message-ID: <199734.c1304741286@nixpkgs.nixlore.dev>
In-Reply-To: <199734@nixpkgs.nixlore.dev>
References: <199734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199734#issuecomment-1304741286
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 199734` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- imgproxy
```sh
error: builder for '/nix/store/dnwh3ixr8z6h9d8q7i32y951kcfn02cb-imgproxy-3.10.0-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       >     github.com/fsouza/fake-gcs-server/fakestorage: github.com/fsouza/fake-gcs-server@v1.42.0: Get "https://proxy.golang.org/github.com/fsouza/fake-gcs-server/@v/v1.42.0.zip": x509: OSStatus -26276
       > github.com/imgproxy/imgproxy/v3/transport/s3 tested by
       >       github.com/imgproxy/imgproxy/v3/transport/s3.test imports
       >      github.com/johannesboyne/gofakes3: github.com/johannesboyne/gofakes3@v0.0.0-20220627085814-c3ac35da23b2: Get "https://proxy.golang.org/github.com/johannesboyne/gofakes3/@v/v0.0.0-20220627085814-c3ac35da23b2.zip": x509: OSStatus -26276
       > github.com/imgproxy/imgproxy/v3/transport/s3 tested by
       >     github.com/imgproxy/imgproxy/v3/transport/s3.test imports
       >      github.com/johannesboyne/gofakes3/backend/s3mem: github.com/johannesboyne/gofakes3@v0.0.0-20220627085814-c3ac35da23b2: Get "https://proxy.golang.org/github.com/johannesboyne/gofakes3/@v/v0.0.0-20220627085814-c3ac35da23b2.zip": x509: OSStatus -26276
       > github.com/imgproxy/imgproxy/v3/transport/swift tested by
       >    github.com/imgproxy/imgproxy/v3/transport/swift.test imports
       >   github.com/ncw/swift/v2/swifttest: github.com/ncw/swift/v2@v2.0.1: Get "https://proxy.golang.org/github.com/ncw/swift/v2/@v/v2.0.1.zip": x509: OSStatus -26276
       For full logs, run 'nix log /nix/store/dnwh3ixr8z6h9d8q7i32y951kcfn02cb-imgproxy-3.10.0-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/a98hjz4w29w2q106l5kwwk3rbdackwr2-imgproxy-3.10.0.drv' failed to build
```
