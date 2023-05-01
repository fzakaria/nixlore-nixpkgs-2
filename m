From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: cross compilation support
Date: Mon, 01 May 2023 21:16:38 +0000
Message-ID: <229265.c1530295623@nixpkgs.nixlore.dev>
In-Reply-To: <229265@nixpkgs.nixlore.dev>
References: <229265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229265#issuecomment-1530295623
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-instantiate . -A pkgsCross.aarch64-multiplatform.ungoogled-chromium
/nix/store/va4rvfk8i5q7pgl9g7l0wph9s5aj3lfc-ungoogled-chromium-aarch64-unknown-linux-gnu-112.0.5615.165.drv
$ nix-build /nix/store/va4rvfk8i5q7pgl9g7l0wph9s5aj3lfc-ungoogled-chromium-aarch64-unknown-linux-gnu-112.0.5615.165.drv
/nix/store/w2waiscdk40d07cd3f5x0hjca32j65gz-ungoogled-chromium-aarch64-unknown-linux-gnu-112.0.5615.165
```

@ofborg build pkgsCross.aarch64-multiplatform.ungoogled-chromium
