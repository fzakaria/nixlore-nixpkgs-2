From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-plugins.matrix-synapse-mjolnir-antispam: 1.2.1 -> 1.3.1
Date: Thu, 10 Feb 2022 09:27:28 +0000
Message-ID: <158930.r878550739@nixpkgs.nixlore.dev>
In-Reply-To: <158930@nixpkgs.nixlore.dev>
References: <158930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158930#pullrequestreview-878550739
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Version `1.3.1` there were no changes since 2020 (https://github.com/matrix-org/mjolnir/tree/v1.3.1/synapse_antispam).

But when the mjolnir PR #157720 gets merged, we need to apply the fixes pushed since the `1.3.1` tag (https://github.com/matrix-org/mjolnir/commits/main/synapse_antispam).

Since the antispam module depends on mjolnir, I'll update them both together in the future.
