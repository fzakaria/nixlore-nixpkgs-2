From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grace: init at 0.0.1
Date: Sat, 12 Nov 2022 17:38:21 +0000
Message-ID: <200624.c1312535486@nixpkgs.nixlore.dev>
In-Reply-To: <200624@nixpkgs.nixlore.dev>
References: <200624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200624#issuecomment-1312535486
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux build log...
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/dqggbh7dj32cf0fxylzyrq89dckm1i7w-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage .
internal/unsafeheader
internal/race
internal/goos
internal/goexperiment
internal/itoa
encoding
math/bits
unicode/utf8
internal/nettrace
internal/goarch
unicode
sync/atomic
runtime/internal/syscall
internal/cpu
internal/abi
runtime/internal/math
runtime/internal/sys
github.com/rivo/uniseg
math
runtime/internal/atomic
internal/bytealg
runtime
internal/reflectlite
sync
internal/singleflight
internal/testlog
runtime/cgo
errors
sort
strconv
internal/oserror
path
vendor/golang.org/x/net/dns/dnsmessage
io
syscall
bytes
strings
reflect
bufio
regexp/syntax
internal/syscall/execenv
internal/syscall/unix
time
regexp
context
io/fs
internal/poll
internal/fmtsort
encoding/binary
encoding/base64
golang.org/x/sys/unix
os
internal/godebug
github.com/mattn/go-runewidth
os/signal
path/filepath
fmt
internal/intern
os/exec
net/netip
encoding/hex
net/url
flag
encoding/csv
text/template/parse
golang.org/x/term
github.com/aquasecurity/table
text/template
net
github.com/liamg/grace/tracer/netw
github.com/spf13/pflag
github.com/liamg/grace/tracer/annotation
github.com/spf13/cobra
# github.com/liamg/grace/tracer/annotation
tracer/annotation/ptrace.go:18:7: undefined: unix.PTRACE_GETFPREGS
tracer/annotation/ptrace.go:19:7: undefined: unix.PTRACE_SETFPREGS
tracer/annotation/ptrace.go:22:7: undefined: unix.PTRACE_GETFPXREGS
tracer/annotation/ptrace.go:23:7: undefined: unix.PTRACE_SETFPXREGS
tracer/annotation/mmap.go:22:8: undefined: unix.MAP_32BIT
```
