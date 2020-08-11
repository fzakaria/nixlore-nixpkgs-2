From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appcsxcad: init at unstable-2020-01-04
Date: Tue, 11 Aug 2020 05:45:31 +0000
Message-ID: <95138.c671739512@nixpkgs.nixlore.dev>
In-Reply-To: <95138@nixpkgs.nixlore.dev>
References: <95138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95138#issuecomment-671739512
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also please remove the shell scrip which gets moved into bin, it's not properly wrapped
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-95138]$ tree ./results/appcsxcad/bin/
./results/appcsxcad/bin/
├── AppCSXCAD
└── AppCSXCAD.sh
```
