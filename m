From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.angrcli: init at 1.1.1
Date: Thu, 17 Jun 2021 20:41:30 +0000
Message-ID: <126515.r686801208@nixpkgs.nixlore.dev>
In-Reply-To: <126515@nixpkgs.nixlore.dev>
References: <126515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126515#pullrequestreview-686801208
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a cli command export..
```
$ tree -L 2 ./results/python38Packages.angrcli/
./results/python38Packages.angrcli/
├── lib
│   └── python3.8
└── nix-support
    └── propagated-build-inputs
```

Can we get upstream to export a proper `entry_points`?
