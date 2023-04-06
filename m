From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_keybase:_6.0.2_=E2=86=92_6.0.4?=
Date: Thu, 06 Apr 2023 17:45:35 +0000
Message-ID: <219045.c1499414207@nixpkgs.nixlore.dev>
In-Reply-To: <219045@nixpkgs.nixlore.dev>
References: <219045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219045#issuecomment-1499414207
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `go: inconsistent vendoring in /build/source/go:`

I too get such errors! When trying to update `pistol`:

```
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage ./cmd/pistol
go: inconsistent vendoring in /build/source:
	github.com/adrg/xdg@v0.4.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/alecthomas/chroma/v2@v2.7.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/alessio/shellescape@v1.4.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/alexflint/go-arg@v1.4.3: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/doronbehar/magicmime@v0.1.1-0.20211127135329-3de4ff29dc49: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/dustin/go-humanize@v1.0.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/mholt/archiver/v3@v3.5.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/nwaples/rardecode@v1.1.3: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/sirupsen/logrus@v1.9.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/alexflint/go-scalar@v1.1.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/andybalholm/brotli@v1.0.5: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/dlclark/regexp2@v1.8.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/dsnet/compress@v0.0.2-0.20210315054119-f66993602bf5: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/golang/snappy@v0.0.4: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/klauspost/compress@v1.16.3: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/klauspost/pgzip@v1.2.5: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/pierrec/lz4/v4@v4.1.17: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/ulikunitz/xz@v0.5.11: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	github.com/xi2/xz@v0.0.0-20171230120015-48954b6210f8: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
	golang.org/x/sys@v0.6.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt

	To ignore the vendor directory, use -mod=readonly or -mod=mod.
	To sync the vendor directory, run:
		go mod vendor

```

cc @kalbasit @Mic92
