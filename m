From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gopls fails due to `GOPROXY=off`
Date: Tue, 14 Jun 2022 12:03:38 +0000
Message-ID: <177632.c1155092475@nixpkgs.nixlore.dev>
In-Reply-To: <177632@nixpkgs.nixlore.dev>
References: <177632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177632#issuecomment-1155092475
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
> go env
GO111MODULE=""
GOARCH="amd64"
GOBIN=""
GOCACHE="/home/hugo/.cache/go-build"
GOENV="/home/hugo/.config/go/env"
GOEXE=""
GOEXPERIMENT=""
GOFLAGS=""
GOHOSTARCH="amd64"
GOHOSTOS="linux"
GOINSECURE=""
GOMODCACHE="/home/hugo/.cache/golang/pkg/mod"
GONOPROXY=""
GONOSUMDB=""
GOOS="linux"
GOPATH="/home/hugo/.cache/golang"
GOPRIVATE=""
GOPROXY="direct"
GOROOT="/nix/store/v6sdabcswxfmrpc9kd2mcxrbbds0fjds-go-1.17.10/share/go"
GOSUMDB="sum.golang.org"
GOTMPDIR=""
GOTOOLDIR="/nix/store/v6sdabcswxfmrpc9kd2mcxrbbds0fjds-go-1.17.10/share/go/pkg/tool/linux_amd64"
GOVCS=""
GOVERSION="go1.17.10"
GCCGO="gccgo"
AR="ar"
CC="gcc"
CXX="g++"
CGO_ENABLED="1"
GOMOD="/home/hugo/XXXXXXX/go.mod"
CGO_CFLAGS="-g -O2"
CGO_CPPFLAGS=""
CGO_CXXFLAGS="-g -O2"
CGO_FFLAGS="-g -O2"
CGO_LDFLAGS="-g -O2"
PKG_CONFIG="pkg-config"
GOGCCFLAGS="-fPIC -m64 -pthread -fmessage-length=0 -fdebug-prefix-map=/tmp/go-build3258002267=/tmp/go-build -gno-record-gcc-switch
es"
```

```console
> cat $(go env GOENV)
cat: /home/hugo/.config/go/env: No such file or directory
```
