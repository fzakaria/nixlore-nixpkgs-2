From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.frozendict: 1.2 -> 2.0.6
Date: Tue, 17 Aug 2021 18:07:21 +0000
Message-ID: <134132.r732076330@nixpkgs.nixlore.dev>
In-Reply-To: <134132@nixpkgs.nixlore.dev>
References: <134132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134132#pullrequestreview-732076330
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

causes quite a few regressions:

```
https://github.com/NixOS/nixpkgs/pull/134132

1 package marked as broken and skipped:
markdown-anki-decks

8 packages failed to build:
matrix-synapse matrix-synapse-plugins.matrix-synapse-mjolnir-antispam matrixcli octoprint python38Packages.canonicaljson python38Packages.signedjson python39Packages.canonicaljson python39Packages.signedjson

4 packages built:
python38Packages.frozendict python38Packages.genanki python39Packages.frozendict python39Packages.genanki
```
