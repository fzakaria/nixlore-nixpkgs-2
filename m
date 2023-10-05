From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activate-linux: unstable-2022-05-22 -> 1.1.0
Date: Thu, 05 Oct 2023 17:54:43 +0000
Message-ID: <259189.rc1347788780@nixpkgs.nixlore.dev>
In-Reply-To: <259189.patch.e6e341bb5fa2@nixpkgs.nixlore.dev>
References: <259189@nixpkgs.nixlore.dev> <259189.patch.e6e341bb5fa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259189#discussion_r1347788780
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/activate-linux/default.nix b/pkgs/applications/misc/activate-linux/default.nix
> @@ -24,19 +27,38 @@ stdenv.mkDerivation rec {
>    ];

```suggestion
    wayland-scanner
  ];
```

wayland-scanner is used
