From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_krane:_2.3.4_=E2=86=92_2.4.0?=
Date: Sat, 22 Jan 2022 21:40:48 +0000
Message-ID: <156172.r860243931@nixpkgs.nixlore.dev>
In-Reply-To: <156172@nixpkgs.nixlore.dev>
References: <156172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156172#pullrequestreview-860243931
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Built on `x86_64-darwin`, tested resulting binary aswell:
```
/nix/store/hhzxg0rd7mcsr3hl4lqc8nfmxgnvjm1i-krane-2.4.0/ bin/krane
Krane commands:
  .krane-wrapped deploy NAMESPACE CONTEXT                        # Ship resources to a namespace
  .krane-wrapped global-deploy CONTEXT --selector='label=value'  # Ship non-namespaced resources to a cluster
  .krane-wrapped help [COMMAND]                                  # Describe available commands or one specific command
  .krane-wrapped render                                          # Render templates
  .krane-wrapped restart NAMESPACE CONTEXT                       # Restart the pods in one or more deployments
  .krane-wrapped run NAMESPACE CONTEXT f, --template=TEMPLATE    # Run a pod that exits upon completing a task
  .krane-wrapped version                                         # Prints the version
```

Reviewed-by: ghost <ghost@users.noreply.github.com>
