From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 4.0.4 -> 4.0.5
Date: Sun, 01 Nov 2020 12:57:45 +0000
Message-ID: <102309.c720084111@nixpkgs.nixlore.dev>
In-Reply-To: <102309@nixpkgs.nixlore.dev>
References: <102309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102309#issuecomment-720084111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102309` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- lxd

  8 packages built:

- anbox
- haskellPackages.bindings-lxc
- lxc
- pipework
- python27Packages.lxc
- rubyPackages.ruby-lxc (rubyPackages_2_6.ruby-lxc)
- rubyPackages_2_5.ruby-lxc
- rubyPackages_2_7.ruby-lxc
```
unpacking sources
unpacking source archive /nix/store/pnm2ffmwgk2s1lxnh1ndgc41zg0i2lrj-lxd-4.7.tar.gz
source root is lxd-4.7
setting SOURCE_DATE_EPOCH to timestamp 1602798566 of file lxd-4.7/_dist/deps/raft/test/unit/test_uv_writer.c
patching sources
configuring
building
/build/go/src/github.com/lxc/lxd /build
/build
golang.org/x/crypto/internal/subtle
golang.org/x/net/html/atom
google.golang.org/protobuf/internal/flags
github.com/lxc/lxd/lxd/include
google.golang.org/protobuf/internal/set
golang.org/x/sys/internal/unsafeheader
golang.org/x/crypto/salsa20/salsa
google.golang.org/protobuf/internal/pragma
gopkg.in/macaroon-bakery.v2/internal/httputil
golang.org/x/crypto/poly1305
github.com/lxc/lxd/shared/ioprogress
google.golang.org/protobuf/internal/detrand
golang.org/x/sys/cpu
github.com/lxc/lxd/shared/units
github.com/pkg/errors
golang.org/x/sys/unix
gopkg.in/errgo.v1
google.golang.org/protobuf/internal/version
github.com/juju/webbrowser
gopkg.in/robfig/cron.v2
golang.org/x/crypto/curve25519
golang.org/x/net/html
github.com/rogpeppe/fastuuid
github.com/lxc/lxd/shared/logger
github.com/flosch/pongo2
github.com/lxc/lxd/shared/api
google.golang.org/protobuf/internal/errors
github.com/lxc/lxd/shared/validate
github.com/lxc/lxd/shared/cancel
github.com/julienschmidt/httprouter
github.com/gorilla/websocket
golang.org/x/net/publicsuffix
golang.org/x/crypto/nacl/secretbox
google.golang.org/protobuf/encoding/protowire
golang.org/x/crypto/blake2b
gopkg.in/macaroon.v2
google.golang.org/protobuf/reflect/protoreflect
golang.org/x/crypto/nacl/box
gopkg.in/macaroon-bakery.v2/bakery/checkers
google.golang.org/protobuf/internal/encoding/messageset
google.golang.org/protobuf/internal/descopts
google.golang.org/protobuf/internal/descfmt
google.golang.org/protobuf/runtime/protoiface
google.golang.org/protobuf/internal/strs
google.golang.org/protobuf/internal/order
google.golang.org/protobuf/internal/genid
google.golang.org/protobuf/reflect/protoregistry
google.golang.org/protobuf/internal/encoding/text
gopkg.in/httprequest.v1
google.golang.org/protobuf/proto
google.golang.org/protobuf/internal/encoding/defval
github.com/lxc/lxd/shared
google.golang.org/protobuf/encoding/prototext
google.golang.org/protobuf/internal/filedesc
google.golang.org/protobuf/internal/encoding/tag
google.golang.org/protobuf/internal/impl
google.golang.org/protobuf/internal/filetype
github.com/lxc/lxd/shared/osarch
google.golang.org/protobuf/runtime/protoimpl
github.com/lxc/lxd/shared/simplestreams
github.com/golang/protobuf/proto
gopkg.in/macaroon-bakery.v2/bakery/internal/macaroonpb
gopkg.in/macaroon-bakery.v2/bakery
gopkg.in/macaroon-bakery.v2/httpbakery
github.com/lxc/lxd/client
github.com/spf13/pflag
github.com/lxc/lxd/shared/idmap
github.com/lxc/lxd/shared/version
github.com/spf13/cobra
github.com/lxc/lxd/fuidshift
github.com/fvbommel/sortorder
github.com/cpuguy83/go-md2man/vendor/github.com/shurcooL/sanitized_anchor_name
gopkg.in/retry.v1
github.com/mattn/go-runewidth
golang.org/x/crypto/ssh/terminal
github.com/lxc/lxd/shared/log15/stack
github.com/lxc/lxd/shared/log15/term
github.com/mattn/go-isatty
github.com/juju/go4/lock
github.com/gosexy/gettext
github.com/juju/schema
gopkg.in/yaml.v2
github.com/cpuguy83/go-md2man/vendor/github.com/russross/blackfriday/v2
github.com/mattn/go-colorable
github.com/lxc/lxd/shared/termios
github.com/olekukonko/tablewriter
github.com/juju/persistent-cookiejar
github.com/lxc/lxd/shared/log15
github.com/lxc/lxd/shared/cmd
github.com/lxc/lxd/shared/logging
github.com/cpuguy83/go-md2man/md2man
gopkg.in/juju/environschema.v1
github.com/spf13/cobra/doc
gopkg.in/juju/environschema.v1/form
gopkg.in/macaroon-bakery.v2/httpbakery/form
github.com/lxc/lxd/lxc/config
github.com/lxc/lxd/shared/i18n
github.com/lxc/lxd/lxc/utils
github.com/lxc/lxd/lxc
```
