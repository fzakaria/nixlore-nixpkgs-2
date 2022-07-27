From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Wed, 27 Jul 2022 04:05:47 +0000
Message-ID: <182058.r1051844649@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#pullrequestreview-1051844649
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We really shouldn't revert commit 5643714dea562f0161529ab23058562afeff46d0 by @alyssais -- it was made for a good reason.

Please drop the revert (9c8e3847993b61000085f64259423dad1ca9549e) and cherry-pick e76b10c3acd2f7347b9131c175d54045063e026e instead.

Otherwise LGTM.
