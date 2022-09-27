From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-09-15
Date: Tue, 27 Sep 2022 08:46:40 +0000
Message-ID: <191339.c1259185761@nixpkgs.nixlore.dev>
In-Reply-To: <191339@nixpkgs.nixlore.dev>
References: <191339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191339#issuecomment-1259185761
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bigger regression(s):
- [x] [`python3Packages.celery`](https://hydra.nixos.org/build/192192547): /cc maintainer @fabaff
- [x] [`python3Packages.prance`](https://hydra.nixos.org/build/192190723): /cc maintainer @costrouc
- [x] [`python3Packages.grpcio-tools`](https://hydra.nixos.org/build/191713583): no maintainers, most likely triggered by protobuf update
- [ ] `protobufc` on `*-darwin`, most likely due to update in 5b1dd9111713
