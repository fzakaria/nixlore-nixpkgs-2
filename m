From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.treq: 22.1.0 -> 22.2.0
Date: Sun, 13 Feb 2022 06:26:03 +0000
Message-ID: <158972.r880941378@nixpkgs.nixlore.dev>
In-Reply-To: <158972@nixpkgs.nixlore.dev>
References: <158972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158972#pullrequestreview-880941378
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/158972

3 packages failed to build:
python310Packages.buildbot python310Packages.buildbot-full python310Packages.buildbot-ui

16 packages built:
buildbot buildbot-full buildbot-ui gnome-keysign magic-wormhole matrix-synapse matrix-synapse-plugins.matrix-synapse-mjolnir-antispam matrix-synapse-plugins.matrix-synapse-shared-secret-auth python310Packages.klein python310Packages.magic-wormhole python310Packages.magic-wormhole-mailbox-server python310Packages.treq python39Packages.klein python39Packages.magic-wormhole-mailbox-server python39Packages.treq tahoe-lafs
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
