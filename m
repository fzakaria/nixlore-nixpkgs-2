From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Mon, 05 Sep 2022 12:46:03 +0000
Message-ID: <183072.r1096401988@nixpkgs.nixlore.dev>
In-Reply-To: <183072@nixpkgs.nixlore.dev>
References: <183072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183072#pullrequestreview-1096401988
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks pretty good to me. Seems like it doesn't revert the cross-build improvements.

This does not implement the loud warning when name collisions are introduced as was discussed in the previous PR, right?

Is there a way to test whether this fixes Hydra's bootstrap-tools job on a local machine (without Hydra)?
