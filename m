From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Sun, 10 Jul 2022 14:23:42 +0000
Message-ID: <179622.c1179738572@nixpkgs.nixlore.dev>
In-Reply-To: <179622@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#issuecomment-1179738572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgs/applications/networking/cluster/argocd-autopilot/default.nix | 2 +-
>  pkgs/development/libraries/protolock/default.nix                  | 2 +-
>  pkgs/development/tools/database/sqlc/default.nix                  | 2 +-
>  pkgs/development/tools/pigeon/default.nix                         | 2 +-
>  pkgs/development/tools/proto-contrib/default.nix                  | 2 +-
>  pkgs/development/tools/protoc-gen-twirp_typescript/default.nix    | 2 +-
>  pkgs/development/tools/vgo2nix/default.nix                        | 2 +-
>  pkgs/development/tools/wails/default.nix                          | 2 +-
>  pkgs/servers/endlessh-go/default.nix                              | 2 +-
>  pkgs/servers/http/pomerium/default.nix                            | 2 +-
>  pkgs/servers/monitoring/telegraf/default.nix                      | 2 +-
>  pkgs/shells/hilbish/default.nix                                   | 2 +-
>  pkgs/shells/zsh/zsh-history/default.nix                           | 2 +-
>  pkgs/tools/misc/steampipe/default.nix                             | 2 +-

Double checked those and didn't find any new vendor hash mismatches.

---

I am planning to merge this mid next week.
