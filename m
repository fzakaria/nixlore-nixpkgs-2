From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gopass fails to build on current master
Date: Fri, 22 Jul 2022 07:59:31 +0000
Message-ID: <182440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182440
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `gopass`

### Build log
```
github.com/gopasspw/gopass/pkg/debug
github.com/fatih/color
text/template
vendor/golang.org/x/text/secure/bidirule
github.com/nbutton23/zxcvbn-go/data
filippo.io/age/internal/bech32
github.com/gopasspw/gopass/internal/backend
# github.com/gopasspw/gopass/internal/backend
internal/backend/registry.go:85:45: internal compiler error: assertion failed

Please file a bug report including a short program that triggers the error.
https://go.dev/issue/new
github.com/gopasspw/gopass/pkg/appdir
filippo.io/age/internal/format
filippo.io/age/internal/stream
golang.org/x/crypto/curve25519
github.com/google/go-querystring/query
go.uber.org/atomic
github.com/gopasspw/gopass/internal/backend/crypto/gpg
github.com/ProtonMail/go-crypto/ocb
github.com/cpuguy83/go-md2man/v2/md2man
github.com/nbutton23/zxcvbn-go/adjacency
github.com/nbutton23/zxcvbn-go/frequency
compress/zlib
go.uber.org/multierr
github.com/gopasspw/gopass/internal/backend/crypto/gpg/colons
github.com/hashicorp/golang-lru
github.com/mitchellh/go-homedir
github.com/nbutton23/zxcvbn-go/entropy
gopkg.in/yaml.v3
github.com/ProtonMail/go-crypto/openpgp/internal/algorithm
github.com/google/go-cmp/cmp/internal/value
github.com/gopasspw/gopass/internal/tree
vendor/golang.org/x/net/idna
github.com/caspr-io/yamlpath/segments
github.com/nbutton23/zxcvbn-go/matching
crypto/rand
github.com/dustin/go-humanize
encoding/asn1
crypto/dsa
github.com/nbutton23/zxcvbn-go/scoring
github.com/ProtonMail/go-crypto/openpgp/internal/encoding
crypto/elliptic
github.com/urfave/cli/v2
crypto/ed25519
crypto/rsa
filippo.io/age
github.com/nbutton23/zxcvbn-go
github.com/ProtonMail/go-crypto/openpgp/elgamal
github.com/ProtonMail/go-crypto/openpgp/s2k
golang.org/x/crypto/ed25519
html/template
github.com/google/go-cmp/cmp
github.com/caspr-io/yamlpath
github.com/hashicorp/go-multierror
vendor/golang.org/x/crypto/cryptobyte
crypto/x509/pkix
github.com/martinhoefling/goxkcdpwgen/xkcdpwgen
github.com/gopasspw/gopass/pkg/tempfile
golang.org/x/crypto/argon2
golang.org/x/crypto/bcrypt
github.com/ProtonMail/go-crypto/bitcurves
github.com/ProtonMail/go-crypto/brainpool
github.com/gopasspw/gopass/internal/pwschemes/bcrypt
crypto/ecdsa
github.com/jsimonetti/pwscheme/md5crypt
github.com/jsimonetti/pwscheme/ssha
github.com/jsimonetti/pwscheme/ssha256
github.com/ProtonMail/go-crypto/openpgp/internal/ecc
github.com/jsimonetti/pwscheme/ssha512
archive/zip
github.com/gopasspw/gopass/internal/pwschemes/argon2i
github.com/gopasspw/gopass/internal/pwschemes/argon2id
github.com/atotto/clipboard
github.com/mitchellh/go-ps
rsc.io/qr/coding
github.com/ProtonMail/go-crypto/openpgp/ecdh
github.com/gopasspw/gopass/pkg/pwgen/xkcdgen
github.com/gopasspw/gopass/internal/tpl
github.com/skip2/go-qrcode/bitset
image/png
github.com/mattn/go-tty
github.com/schollz/closestmatch
github.com/ProtonMail/go-crypto/openpgp/packet
github.com/gopasspw/gopass/internal/action/exit
github.com/gopasspw/gopass/pkg/ctxutil
github.com/gopasspw/gopass/internal/completion/fish
github.com/gopasspw/gopass/internal/completion/zsh
rsc.io/qr
github.com/skip2/go-qrcode/reedsolomon
runtime/pprof
github.com/gopasspw/gopass/internal/out
github.com/gokyle/twofactor
github.com/gopasspw/gopass/pkg/termio
github.com/gopasspw/gopass/internal/queue
github.com/gopasspw/gopass/pkg/gopass/secrets
github.com/skip2/go-qrcode
github.com/gopasspw/gopass/pkg/otp
github.com/gopasspw/gopass/pkg/pinentry/cli
github.com/gopasspw/gopass/pkg/qrcon
github.com/ProtonMail/go-crypto/openpgp
github.com/gopasspw/gopass/pkg/fsutil
archive/tar
github.com/gopasspw/gopass/internal/cache
github.com/gopasspw/gopass/internal/backend/crypto/gpg/gpgconf
github.com/gopasspw/gopass/internal/editor
github.com/gopasspw/gopass/internal/config
github.com/gopasspw/gopass/pkg/pwgen/pwrules
github.com/gopasspw/gopass/internal/reminder
vendor/golang.org/x/net/http/httpproxy
github.com/chzyer/readline
github.com/rs/zerolog/internal/json
net/textproto
github.com/godbus/dbus
crypto/x509
github.com/gopasspw/gopass/pkg/gopass/secrets/secparse
mime/multipart
vendor/golang.org/x/net/http/httpguts
github.com/rs/zerolog
golang.org/x/crypto/ssh
crypto/tls
github.com/twpayne/go-pinentry
github.com/gopasspw/gopass/internal/notify
github.com/gopasspw/gopass/pkg/clipboard
filippo.io/age/agessh
net/http/httptrace
net/http
github.com/muesli/crunchy
golang.org/x/net/context/ctxhttp
github.com/google/go-github/github
github.com/gopasspw/gopass/internal/updater
github.com/gopasspw/gopass/pkg/pwgen
github.com/gopasspw/gopass/internal/action/pwgen
github.com/gopasspw/gopass/internal/cache/ghssh
error: builder for '/nix/store/jplyj4sjq52lcjwhb5zmdkzrs4cyig6m-gopass-1.14.3.drv' failed with exit code 1;
       last 10 log lines:
       > filippo.io/age/agessh
       > net/http/httptrace
       > net/http
       > github.com/muesli/crunchy
       > golang.org/x/net/context/ctxhttp
       > github.com/google/go-github/github
       > github.com/gopasspw/gopass/internal/updater
       > github.com/gopasspw/gopass/pkg/pwgen
       > github.com/gopasspw/gopass/internal/action/pwgen
       > github.com/gopasspw/gopass/internal/cache/ghssh
       For full logs, run 'nix log /nix/store/jplyj4sjq52lcjwhb5zmdkzrs4cyig6m-gopass-1.14.3.drv'.
```

### Notify maintainers
@rvolosatovs @sikmir 

nixpkgs commit 3d65b579338

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182440
