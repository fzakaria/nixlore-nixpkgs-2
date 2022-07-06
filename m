From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "amdvlk: 2022.Q2.2 -> 2022.Q2.3"
Date: Wed, 06 Jul 2022 13:02:15 +0000
Message-ID: <180121.r1030056829@nixpkgs.nixlore.dev>
In-Reply-To: <180121@nixpkgs.nixlore.dev>
References: <180121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180121#pullrequestreview-1030056829
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, seems like quite a few people hit this bug.
I only tested the update with `VK_ICD_FILENAMES=resuit/…/amd_icd64.json` where radv is not loaded at all.

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
