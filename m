From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Fri, 08 Jul 2022 15:10:27 +0000
Message-ID: <179622.c1179096366@nixpkgs.nixlore.dev>
In-Reply-To: <179622@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#issuecomment-1179096366
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Script is running still but all `vendorSha256` were updated.
Files that were changed:
```
 pkgs/applications/networking/cluster/argocd-autopilot/default.nix | 2 +-
 pkgs/development/libraries/protolock/default.nix                  | 2 +-
 pkgs/development/tools/database/sqlc/default.nix                  | 2 +-
 pkgs/development/tools/pigeon/default.nix                         | 2 +-
 pkgs/development/tools/proto-contrib/default.nix                  | 2 +-
 pkgs/development/tools/protoc-gen-twirp_typescript/default.nix    | 2 +-
 pkgs/development/tools/vgo2nix/default.nix                        | 2 +-
 pkgs/development/tools/wails/default.nix                          | 2 +-
 pkgs/servers/endlessh-go/default.nix                              | 2 +-
 pkgs/servers/http/pomerium/default.nix                            | 2 +-
 pkgs/servers/monitoring/telegraf/default.nix                      | 2 +-
 pkgs/shells/hilbish/default.nix                                   | 2 +-
 pkgs/shells/zsh/zsh-history/default.nix                           | 2 +-
 pkgs/tools/misc/steampipe/default.nix                             | 2 +-
```

Packages where the modules don't build with reasons that are not related to broken hashes: `alertmanager-bot deepsea exercism filtron git-hound gobetween httpdump kcli kfctl kubectl-doctor kubectl-evict-pod kubemqctl magnetico ncdns opensnitch opentelemetry-collector-contrib operator-sdk pam_ussh pg_featureserv photon-rss prometheus-nginxlog-exporter safe shadowfox shhgit ssb terraform-providers.buildkite terraform-providers.checkpoint waitron wrap wuzz zfsbackup zrepl`
