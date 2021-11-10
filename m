From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next: 21.11 iteration 1
Date: Wed, 10 Nov 2021 19:27:40 +0000
Message-ID: <144730.r803052958@nixpkgs.nixlore.dev>
In-Reply-To: <144730@nixpkgs.nixlore.dev>
References: <144730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144730#pullrequestreview-803052958
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

From the linux side, this has 0 x86_64-linux build regressions:

```
$ nix-env --option system x86_64-linux -f /home/jon/.cache/nixpkgs-review/pr-144730-1/nixpkgs -qaP --xml --out-path --show-trace --meta
10 packages added:
icu69 (init at 69.1) lldb_12 (init at 12.0.1) lvm2-2_02 (init at 2.02.187) protobuf3_18 (init at 3.18.1) python38Packages.ruamel_base (init at 1.0.0) python38Packages.ruamel_yaml (init at 0.17.16) python38Packages.ruamel_yaml_clib (init at 0.2.4) python39Packages.ruamel_base (init at 1.0.0) python39Packages.ruamel_yaml (init at 0.17.16) python39Packages.ruamel_yaml_clib (init at 0.2.4)

35607 packages updated:
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
