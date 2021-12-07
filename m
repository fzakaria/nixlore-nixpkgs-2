From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfswitch: 0.12.1168 -> 0.13.1201
Date: Tue, 07 Dec 2021 05:48:22 +0000
Message-ID: <148989.c987589672@nixpkgs.nixlore.dev>
In-Reply-To: <148989@nixpkgs.nixlore.dev>
References: <148989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148989#issuecomment-987589672
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work fine for me locally with the above patch:

Build logs:

Click to expand build logs
❯ nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
these derivations will be built:
  /nix/store/r746jrv7zdh561akgm82m4wz672m8zl9-source.drv
  /nix/store/f05pn1xib4jhd0zv508fmqyzfwbqcjsa-tfswitch-0.13.1201-go-modules.drv
  /nix/store/j9ywwzv9g40j44rjrpjy4jkcddcfll35-tfswitch-0.13.1201.drv
building '/nix/store/r746jrv7zdh561akgm82m4wz672m8zl9-source.drv'...

trying https://github.com/warrensbox/terraform-switcher/archive/0.13.1201.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   140    0   140    0     0    238      0 --:--:-- --:--:-- --:--:--   238
100  473k    0  473k    0     0   278k      0 --:--:--  0:00:01 --:--:-- 1234k
unpacking source archive /build/0.13.1201.tar.gz
building '/nix/store/f05pn1xib4jhd0zv508fmqyzfwbqcjsa-tfswitch-0.13.1201-go-modules.drv'...
unpacking sources
unpacking source archive /nix/store/qcilyi3kwjfpw9m38a6a0f07m2sbplwd-source
source root is source
patching sources
configuring
building
running 'vend' to rewrite vendor folder
vend: copying cloud.google.com/go (v0.26.0)
vend: copying github.com/BurntSushi/toml (v0.3.1)
vend: copying github.com/Masterminds/semver (v1.5.0)
vend: copying github.com/OneOfOne/xxhash (v1.2.2)
vend: copying github.com/agext/levenshtein (v1.2.2)
vend: copying github.com/alecthomas/template (v0.0.0-20160405071501-a0175ee3bccc)
vend: copying github.com/alecthomas/units (v0.0.0-20151022065526-2efee857e7cf)
vend: copying github.com/apparentlymart/go-dump (v0.0.0-20180507223929-23540a00eaa3)
vend: copying github.com/apparentlymart/go-textseg (v1.0.0)
vend: copying github.com/apparentlymart/go-textseg/v13 (v13.0.0)
vend: copying github.com/armon/consul-api (v0.0.0-20180202201655-eb2c6b5be1b6)
vend: copying github.com/beorn7/perks (v1.0.0)
vend: copying github.com/bsm/go-vlq (v0.0.0-20150828105119-ec6e8d4f5f4e)
vend: copying github.com/cespare/xxhash (v1.1.0)
vend: copying github.com/chzyer/logex (v1.1.10)
vend: copying github.com/chzyer/readline (v0.0.0-20171208011716-f6d7a1f6fbf3)
vend: copying github.com/chzyer/test (v0.0.0-20180213035817-a1ea475d72b1)
vend: copying github.com/client9/misspell (v0.3.4)
vend: copying github.com/coreos/bbolt (v1.3.2)
vend: copying github.com/coreos/etcd (v3.3.10+incompatible)
vend: copying github.com/coreos/go-semver (v0.2.0)
vend: copying github.com/coreos/go-systemd (v0.0.0-20190321100706-95778dfbb74e)
vend: copying github.com/coreos/pkg (v0.0.0-20180928190104-399ea9e2e55f)
vend: copying github.com/davecgh/go-spew (v1.1.1)
vend: copying github.com/dgrijalva/jwt-go (v3.2.0+incompatible)
vend: copying github.com/dgryski/go-sip13 (v0.0.0-20181026042036-e10d5fee7954)
vend: copying github.com/fsnotify/fsnotify (v1.4.7)
vend: copying github.com/ghodss/yaml (v1.0.0)
vend: copying github.com/go-kit/kit (v0.8.0)
vend: copying github.com/go-logfmt/logfmt (v0.4.0)
vend: copying github.com/go-stack/stack (v1.8.0)
vend: copying github.com/go-test/deep (v1.0.3)
vend: copying github.com/gogo/protobuf (v1.2.1)
vend: copying github.com/golang/glog (v0.0.0-20160126235308-23def4e6c14b)
vend: copying github.com/golang/groupcache (v0.0.0-20190129154638-5b532d6fd5ef)
vend: copying github.com/golang/mock (v1.1.1)
vend: copying github.com/golang/protobuf (v1.3.4)
vend: copying github.com/google/btree (v1.0.0)
vend: copying github.com/google/go-cmp (v0.3.1)
vend: copying github.com/gorilla/websocket (v1.4.0)
vend: copying github.com/grpc-ecosystem/go-grpc-middleware (v1.0.0)
vend: copying github.com/grpc-ecosystem/go-grpc-prometheus (v1.2.0)
vend: copying github.com/grpc-ecosystem/grpc-gateway (v1.9.0)
vend: copying github.com/hashicorp/errwrap (v0.0.0-20180715044906-d6c0cd880357)
vend: copying github.com/hashicorp/go-multierror (v0.0.0-20180717150148-3d5d8f294aa0)
vend: copying github.com/hashicorp/go-version (v1.3.0)
vend: copying github.com/hashicorp/hcl (v1.0.0)
vend: copying github.com/hashicorp/hcl2 (v0.0.0-20191002203319-fb75b3253c80)
vend: copying github.com/hpcloud/tail (v1.0.0)
vend: copying github.com/jessevdk/go-flags (v1.4.0)
vend: copying github.com/jonboulle/clockwork (v0.1.0)
vend: copying github.com/juju/ansiterm (v0.0.0-20180109212912-720a0952cc2a)
vend: copying github.com/julienschmidt/httprouter (v1.2.0)
vend: copying github.com/kiranjthomas/terraform-config-inspect (v0.0.0-20191120205521-a1d709eb2824)
vend: copying github.com/kisielk/errcheck (v1.1.0)
vend: copying github.com/kisielk/gotool (v1.0.0)
vend: copying github.com/konsorten/go-windows-terminal-sequences (v1.0.1)
vend: copying github.com/kr/logfmt (v0.0.0-20140226030751-b84e30acd515)
vend: copying github.com/kr/pretty (v0.1.0)
vend: copying github.com/kr/pty (v1.1.1)
vend: copying github.com/kr/text (v0.1.0)
vend: copying github.com/kylelemons/godebug (v1.1.0)
vend: copying github.com/lunixbochs/vtclean (v0.0.0-20170504063817-d14193dfc626)
vend: copying github.com/magiconair/properties (v1.8.1)
vend: copying github.com/manifoldco/promptui (v0.2.2-0.20180308161052-c0c0d3afc6a0)
vend: copying github.com/mattn/go-colorable (v0.0.9)
vend: copying github.com/mattn/go-isatty (v0.0.3)
vend: copying github.com/matttproud/golang_protobuf_extensions (v1.0.1)
vend: copying github.com/mitchellh/go-homedir (v1.1.0)
vend: copying github.com/mitchellh/go-wordwrap (v1.0.0)
vend: copying github.com/mitchellh/mapstructure (v1.1.2)
vend: copying github.com/mwitkow/go-conntrack (v0.0.0-20161129095857-cc309e4a2223)
vend: copying github.com/oklog/ulid (v1.3.1)
vend: copying github.com/onsi/ginkgo (v1.7.0)
vend: copying github.com/onsi/gomega (v1.4.3)
vend: copying github.com/pborman/getopt (v0.0.0-20170112200414-7148bc3a4c30)
vend: copying github.com/pelletier/go-toml (v1.4.0)
vend: copying github.com/pkg/errors (v0.8.0)
vend: copying github.com/pmezard/go-difflib (v1.0.0)
vend: copying github.com/prometheus/client_golang (v0.9.3)
vend: copying github.com/prometheus/client_model (v0.0.0-20190129233127-fd36f4220a90)
vend: copying github.com/prometheus/common (v0.4.0)
vend: copying github.com/prometheus/procfs (v0.0.0-20190507164030-5867b95ac084)
vend: copying github.com/prometheus/tsdb (v0.7.1)
vend: copying github.com/rogpeppe/fastuuid (v0.0.0-20150106093220-6724a57986af)
vend: copying github.com/sergi/go-diff (v1.0.0)
vend: copying github.com/sirupsen/logrus (v1.2.0)
vend: copying github.com/soheilhy/cmux (v0.1.4)
vend: copying github.com/spaolacci/murmur3 (v0.0.0-20180118202830-f09979ecbc72)
vend: copying github.com/spf13/afero (v1.2.2)
vend: copying github.com/spf13/cast (v1.3.0)
vend: copying github.com/spf13/jwalterweatherman (v1.1.0)
vend: copying github.com/spf13/pflag (v1.0.3)
vend: copying github.com/spf13/viper (v1.4.0)
vend: copying github.com/stretchr/objx (v0.1.1)
vend: copying github.com/stretchr/testify (v1.3.0)
vend: copying github.com/tmc/grpc-websocket-proxy (v0.0.0-20190109142713-0ad062ec5ee5)
vend: copying github.com/ugorji/go (v1.1.4)
vend: copying github.com/vmihailenco/msgpack (v3.3.3+incompatible)
vend: copying github.com/vmihailenco/msgpack/v4 (v4.3.12)
vend: copying github.com/vmihailenco/tagparser (v0.1.1)
vend: copying github.com/xiang90/probing (v0.0.0-20190116061207-43a291ad63a2)
vend: copying github.com/xordataexchange/crypt (v0.0.3-0.20170626215501-b2862e3d0a77)
vend: copying github.com/zclconf/go-cty (v1.8.0)
vend: copying go.etcd.io/bbolt (v1.3.2)
vend: copying go.uber.org/atomic (v1.4.0)
vend: copying go.uber.org/multierr (v1.1.0)
vend: copying go.uber.org/zap (v1.10.0)
vend: copying golang.org/x/crypto (v0.0.0-20190426145343-a29dc8fdc734)
vend: copying golang.org/x/lint (v0.0.0-20190313153728-d0100b6bd8b3)
vend: copying golang.org/x/net (v0.0.0-20200301022130-244492dfa37a)
vend: copying golang.org/x/oauth2 (v0.0.0-20180821212333-d2e6202438be)
vend: copying golang.org/x/sync (v0.0.0-20190423024810-112230192c58)
vend: copying golang.org/x/sys (v0.0.0-20210630005230-0f9fa26af87c)
vend: copying golang.org/x/text (v0.3.5)
vend: copying golang.org/x/time (v0.0.0-20190308202827-9d24e82272b4)
vend: copying golang.org/x/tools (v0.0.0-20190311212946-11955173bddd)
vend: copying google.golang.org/appengine (v1.6.5)
vend: copying google.golang.org/genproto (v0.0.0-20180817151627-c66870c02cf8)
vend: copying google.golang.org/grpc (v1.21.0)
vend: copying gopkg.in/alecthomas/kingpin.v2 (v2.2.6)
vend: copying gopkg.in/check.v1 (v1.0.0-20180628173108-788fd7840127)
vend: copying gopkg.in/fsnotify.v1 (v1.4.7)
vend: copying gopkg.in/resty.v1 (v1.12.0)
vend: copying gopkg.in/tomb.v1 (v1.0.0-20141024135613-dd632973f1e7)
vend: copying gopkg.in/yaml.v2 (v2.2.2)
vend: copying honnef.co/go/tools (v0.0.0-20190102054323-c2f93a96b099)
vend: copying howett.net/plist (v0.0.0-20181124034731-591f970eefbb)
installing
building '/nix/store/j9ywwzv9g40j44rjrpjy4jkcddcfll35-tfswitch-0.13.1201.drv'...
unpacking sources
unpacking source archive /nix/store/qcilyi3kwjfpw9m38a6a0f07m2sbplwd-source
source root is source
patching sources
configuring
building
Building subPackage .
internal/unsafeheader
internal/cpu
internal/bytealg
runtime/internal/atomic
runtime/internal/sys
runtime/internal/math
runtime
internal/reflectlite
errors
math/bits
math
unicode/utf8
strconv
internal/race
sync/atomic
sync
unicode
reflect
sort
internal/fmtsort
io
internal/oserror
syscall
internal/syscall/unix
time
internal/poll
internal/syscall/execenv
internal/testlog
path
io/fs
os
fmt
bytes
encoding
encoding/binary
encoding/base64
strings
unicode/utf16
encoding/json
regexp/syntax
regexp
github.com/Masterminds/semver
bufio
github.com/agext/levenshtein
github.com/apparentlymart/go-textseg/textseg
github.com/mitchellh/go-wordwrap
encoding/gob
github.com/zclconf/go-cty/cty/set
golang.org/x/text/transform
golang.org/x/text/unicode/norm
hash
hash/crc32
hash/crc64
math/rand
math/big
github.com/zclconf/go-cty/cty
github.com/zclconf/go-cty/cty/convert
runtime/debug
github.com/zclconf/go-cty/cty/function
github.com/hashicorp/hcl2/hcl
github.com/google/go-cmp/cmp/internal/diff
github.com/google/go-cmp/cmp/internal/flags
github.com/google/go-cmp/cmp/internal/function
github.com/google/go-cmp/cmp/internal/value
github.com/google/go-cmp/cmp
encoding/csv
github.com/apparentlymart/go-textseg/v13/textseg
github.com/zclconf/go-cty/cty/gocty
github.com/zclconf/go-cty/cty/json
github.com/zclconf/go-cty/cty/function/stdlib
path/filepath
github.com/hashicorp/hcl2/hcl/hclsyntax
github.com/hashicorp/hcl2/hclwrite
github.com/hashicorp/hcl2/gohcl
io/ioutil
github.com/hashicorp/hcl2/hcl/json
github.com/hashicorp/hcl2/hclparse
github.com/hashicorp/hcl/hcl/strconv
github.com/hashicorp/hcl/hcl/token
github.com/hashicorp/hcl/hcl/ast
github.com/hashicorp/hcl/hcl/scanner
github.com/hashicorp/hcl/hcl/parser
github.com/hashicorp/hcl/json/token
github.com/hashicorp/hcl/json/scanner
github.com/hashicorp/hcl/json/parser
github.com/hashicorp/hcl
github.com/kiranjthomas/terraform-config-inspect/tfconfig
container/list
context
vendor/golang.org/x/net/dns/dnsmessage
internal/nettrace
internal/singleflight
runtime/cgo
net
os/signal
github.com/chzyer/readline
github.com/lunixbochs/vtclean
github.com/juju/ansiterm/tabwriter
github.com/mattn/go-isatty
github.com/mattn/go-colorable
github.com/juju/ansiterm
github.com/manifoldco/promptui/list
github.com/manifoldco/promptui/screenbuf
net/url
text/template/parse
text/template
github.com/manifoldco/promptui
github.com/pborman/getopt
golang.org/x/sys/internal/unsafeheader
golang.org/x/sys/unix
github.com/fsnotify/fsnotify
text/tabwriter
github.com/hashicorp/hcl/hcl/printer
flag
log
compress/flate
compress/gzip
crypto/internal/subtle
crypto/subtle
crypto/cipher
crypto/aes
crypto/rand
crypto
crypto/des
crypto/elliptic
crypto/internal/randutil
crypto/sha512
encoding/asn1
vendor/golang.org/x/crypto/cryptobyte/asn1
vendor/golang.org/x/crypto/cryptobyte
crypto/ecdsa
crypto/ed25519/internal/edwards25519
crypto/ed25519
crypto/hmac
crypto/md5
crypto/rc4
crypto/rsa
crypto/sha1
crypto/sha256
crypto/dsa
encoding/hex
crypto/x509/pkix
encoding/pem
crypto/x509
vendor/golang.org/x/crypto/internal/subtle
vendor/golang.org/x/crypto/chacha20
vendor/golang.org/x/crypto/poly1305
vendor/golang.org/x/sys/cpu
vendor/golang.org/x/crypto/chacha20poly1305
vendor/golang.org/x/crypto/curve25519
vendor/golang.org/x/crypto/hkdf
crypto/tls
vendor/golang.org/x/text/transform
vendor/golang.org/x/text/unicode/bidi
vendor/golang.org/x/text/secure/bidirule
vendor/golang.org/x/text/unicode/norm
vendor/golang.org/x/net/idna
net/textproto
vendor/golang.org/x/net/http/httpguts
vendor/golang.org/x/net/http/httpproxy
vendor/golang.org/x/net/http2/hpack
mime
mime/quotedprintable
mime/multipart
net/http/httptrace
net/http/internal
net/http
github.com/magiconair/properties
github.com/mitchellh/mapstructure
github.com/pelletier/go-toml
github.com/spf13/afero/mem
github.com/spf13/afero
html
html/template
github.com/spf13/cast
github.com/spf13/jwalterweatherman
github.com/spf13/pflag
gopkg.in/yaml.v2
github.com/spf13/viper
archive/zip
github.com/hashicorp/go-version
os/exec
github.com/mitchellh/go-homedir
os/user
github.com/warrensbox/terraform-switcher/lib
github.com/warrensbox/terraform-switcher
Building subPackage ./lib
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gcdaxzvpkw5pi7khw4ahpiqisz1l22js-tfswitch-0.13.1201
shrinking /nix/store/gcdaxzvpkw5pi7khw4ahpiqisz1l22js-tfswitch-0.13.1201/bin/tfswitch
strip is /nix/store/sgrwh6jsrshrnicqi67fck336q6ldh2d-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gcdaxzvpkw5pi7khw4ahpiqisz1l22js-tfswitch-0.13.1201/bin
patching script interpreter paths in /nix/store/gcdaxzvpkw5pi7khw4ahpiqisz1l22js-tfswitch-0.13.1201
checking for references to /build/ in /nix/store/gcdaxzvpkw5pi7khw4ahpiqisz1l22js-tfswitch-0.13.1201...
/nix/store/gcdaxzvpkw5pi7khw4ahpiqisz1l22js-tfswitch-0.13.1201

Testing done:
``` shellsession
❯ cd /nix/store/gcdaxzvpkw5pi7khw4ahpiqisz1l22js-tfswitch-0.13.1201

store/gcdaxzvpkw5pi7khw4ahpiqisz1l22js-tfswitch-0.13.1201/bin🔒
❯ ./tfswitch --version

Version: 0.12.0


store/gcdaxzvpkw5pi7khw4ahpiqisz1l22js-tfswitch-0.13.1201/bin🔒
❯ ./tfswitch --bin=/home/sibi/bin/terraform --latest
Switched terraform to version "1.0.11"
```
