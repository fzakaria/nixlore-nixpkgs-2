From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 19 Sep 2021 17:07:49 +0000
Message-ID: <119110.c922505900@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-922505900
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In latest branch error building package:
```
these derivations will be built:
  /nix/store/8kpf7i5qa6ijd11kv49fd910l7nwqjvy-esbuild-0.12.17.drv
  /nix/store/4hhb8icb26qdlhmnjf7vs7f52kwd7r45-peertube-client-3.4.0.drv
  /nix/store/gy23ji3ds8h0lf7sqhwb9mv8xl7zxmmj-peertube-3.4.0.drv
building '/nix/store/8kpf7i5qa6ijd11kv49fd910l7nwqjvy-esbuild-0.12.17.drv'...
unpacking sources
unpacking source archive /nix/store/7njljpixywy3x3xdrx9ivvh6pp63xq3j-source
source root is source
patching sources
configuring
building
Building subPackage ./cmd/esbuild
go: inconsistent vendoring in /build/source:
        golang.org/x/sys@v0.0.0-20200501145240-bc7a7d42d5c3: is explicitly required in go.mod, but vendor/modules.txt indicates golang.org/x/sys@v0.0.0-20210908233432-aa78b53d3365

        To ignore the vendor directory, use -mod=readonly or -mod=mod.
        To sync the vendor directory, run:
                go mod vendor
builder for '/nix/store/8kpf7i5qa6ijd11kv49fd910l7nwqjvy-esbuild-0.12.17.drv' failed with exit code 1
cannot build derivation '/nix/store/4hhb8icb26qdlhmnjf7vs7f52kwd7r45-peertube-client-3.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gy23ji3ds8h0lf7sqhwb9mv8xl7zxmmj-peertube-3.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gy23ji3ds8h0lf7sqhwb9mv8xl7zxmmj-peertube-3.4.0.drv' failed

```
