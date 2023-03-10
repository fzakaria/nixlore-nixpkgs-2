From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5/qtwebchannel.nix: omit $bin output if cross
Date: Fri, 10 Mar 2023 20:54:37 +0000
Message-ID: <220316.c1464459724@nixpkgs.nixlore.dev>
In-Reply-To: <220316@nixpkgs.nixlore.dev>
References: <220316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220316#issuecomment-1464459724
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's no binaries in $bin even when not cross-compiling

so these files aren't created when cross-compiling

```
$ tree ./result-bin
./result-bin
└── lib
    └── qt-5.15.8
        └── qml
            └── QtWebChannel
                ├── libdeclarative_webchannel.so
                ├── plugins.qmltypes
                └── qmldir
