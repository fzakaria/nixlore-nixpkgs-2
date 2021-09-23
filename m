From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-plugins.matrix-synapse-mjolnir-antispam: 0.1.19 -> 1.1.20
Date: Thu, 23 Sep 2021 10:10:54 +0000
Message-ID: <139117.r761826219@nixpkgs.nixlore.dev>
In-Reply-To: <139117@nixpkgs.nixlore.dev>
References: <139117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139117#pullrequestreview-761826219
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Checksum matches the one from my other PR adding mjolnir itself at version 1.1.20.

The AntiSpam Plugin itself wasn't updated [since 2020](https://github.com/matrix-org/mjolnir/tree/main/synapse_antispam).

Synapse (1.42.0) starts and reports no errors regarding the antispam plugin.

Reviewed-by: jojosch <jojosch@users.noreply.github.com>
