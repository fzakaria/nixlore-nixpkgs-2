From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adcli: init at 0.9.1
Date: Thu, 14 Jul 2022 07:19:19 +0000
Message-ID: <181261.r1038406631@nixpkgs.nixlore.dev>
In-Reply-To: <181261@nixpkgs.nixlore.dev>
References: <181261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181261#pullrequestreview-1038406631
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This `sbin` symlink shouldn't be there. You can remove it in `postInstall` with `rm -f $out/sbin`.
```
./results/adcli/
├── bin
│   └── adcli
└── sbin -> bin
```
