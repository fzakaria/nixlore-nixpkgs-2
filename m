From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.google-cloud-bigquery: 2.7.0 -> 2.8.0
Date: Sat, 13 Feb 2021 12:22:57 +0000
Message-ID: <112995.c778611368@nixpkgs.nixlore.dev>
In-Reply-To: <112995@nixpkgs.nixlore.dev>
References: <112995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112995#issuecomment-778611368
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112995` at c6fe0157 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.google-cloud-bigquery

  2 packages built:

- python37Packages.google-cloud-bigquery <https://gist.github.com/acbf27c4fb50c2c8ba8f1c2dfd9f9dab>
- python38Packages.google-cloud-bigquery <https://gist.github.com/a2d01cacb801ffc8387dc7df3c542fa3>

  1 suggestion:

- warning: unused-argument

Unused argument: `grpcio`.
Near pkgs/development/python-modules/google-cloud-bigquery/default.nix:10:3:
```
   |
10 | , grpcio
   |   ^
```
