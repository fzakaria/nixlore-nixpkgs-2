From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.treq: 21.5.0 -> 22.1.0
Date: Mon, 31 Jan 2022 16:49:06 +0000
Message-ID: <157505.r868132552@nixpkgs.nixlore.dev>
In-Reply-To: <157505@nixpkgs.nixlore.dev>
References: <157505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157505#pullrequestreview-868132552
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/157505

5 packages failed to build:
python310Packages.buildbot python310Packages.buildbot-full python310Packages.buildbot-ui python310Packages.klein python39Packages.klein

13 packages built:
buildbot buildbot-full buildbot-ui gnome-keysign magic-wormhole matrix-synapse matrix-synapse-plugins.matrix-synapse-mjolnir-antispam python310Packages.magic-wormhole python310Packages.magic-wormhole-mailbox-server python310Packages.treq python39Packages.magic-wormhole-mailbox-server python39Packages.treq tahoe-lafs
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
