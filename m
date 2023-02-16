From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meek: init at 0.37.0
Date: Thu, 16 Feb 2023 19:45:49 +0000
Message-ID: <156576.r1302168410@nixpkgs.nixlore.dev>
In-Reply-To: <156576@nixpkgs.nixlore.dev>
References: <156576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156576#pullrequestreview-1302168410
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/szbhrs0lhi5anylymyphqmcvgg9dazsb-meek
source root is meek
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage ./appengine
appengine/reflect.go:12:2: cannot find package
appengine/reflect.go:13:2: cannot find package
```
