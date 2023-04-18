From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Drop support for useDune2
Date: Tue, 18 Apr 2023 00:51:05 +0000
Message-ID: <225044.c1512286221@nixpkgs.nixlore.dev>
In-Reply-To: <225044@nixpkgs.nixlore.dev>
References: <225044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225044#issuecomment-1512286221
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seem ok to merge:

```
38 packages failed to build:
advi flitter glsurf ocamlPackages.cohttp-mirage ocamlPackages.conduit-mirage ocamlPackages.dns-certify ocamlPackages.dns-cli ocamlPackages.dns-client-mirage ocamlPackages.dns-mirage ocamlPackages.dns-resolver ocamlPackages.dns-server ocamlPackages.dns-stub ocamlPackages.extlib-1-7-7 ocamlPackages.git-mirage ocamlPackages.git-paf ocamlPackages.git-unix ocamlPackages.happy-eyeballs-mirage ocamlPackages.http-mirage-client ocamlPackages.irmin-git ocamlPackages.irmin-graphql ocamlPackages.irmin-http ocamlPackages.irmin-mirage-git ocamlPackages.irmin-mirage-graphql ocamlPackages.letsencrypt-mirage ocamlPackages.llvm ocamlPackages.magic-trace ocamlPackages.mimic-happy-eyeballs ocamlPackages.mirage-nat ocamlPackages.mirage-protocols ocamlPackages.mirage-stack ocamlPackages.paf ocamlPackages.paf-cohttp ocamlPackages.plotkicadsch ocamlPackages.soundtouch ocamlPackages.taglib ocamlPackages.tcpip ocamlPackages.torch spark2014
```

those are already broken on master. Some of this have a PR awaiting (I tested locally with the two merged and it succeeded: you don't see sail risc v on mac os)
