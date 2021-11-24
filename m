From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: Update alicloud to v1.144.0
Date: Wed, 24 Nov 2021 06:13:02 +0000
Message-ID: <147225.c977564305@nixpkgs.nixlore.dev>
In-Reply-To: <147225@nixpkgs.nixlore.dev>
References: <147225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147225#issuecomment-977564305
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting:

```
nix-build '/nix/store/z92gcdnr3g9wgvdv459mk76ry3ywprl1-terraform-provider-alicloud-1.144.0.drv'
this derivation will be built:
  /nix/store/z92gcdnr3g9wgvdv459mk76ry3ywprl1-terraform-provider-alicloud-1.144.0.drv
building '/nix/store/z92gcdnr3g9wgvdv459mk76ry3ywprl1-terraform-provider-alicloud-1.144.0.drv' on 'ssh-ng://nix@graham.r'...
copying 0 paths...
building '/nix/store/z92gcdnr3g9wgvdv459mk76ry3ywprl1-terraform-provider-alicloud-1.144.0.drv'...
unpacking sources
unpacking source archive /nix/store/58hjmd9flaq2qwql48a0gjzxar92pj70-source
source root is source
patching sources
configuring
building
Building subPackage ./.
vendor/k8s.io/client-go/discovery/discovery_client.go:30:2: cannot find package "." in:
        /build/source/vendor/github.com/googleapis/gnostic/openapiv2
```
