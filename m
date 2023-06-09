From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.85.1 -> 1.85.2
Date: Fri, 09 Jun 2023 21:10:05 +0000
Message-ID: <236684.r1473059930@nixpkgs.nixlore.dev>
In-Reply-To: <236684@nixpkgs.nixlore.dev>
References: <236684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236684#pullrequestreview-1473059930
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This contains a bugfix for certain worker configurations, so I'd merge this now. Hydra seems to have built this fine and I can as well, so this is definitely a racy test. Perhaps they manage to fix the offending tests in the upcoming release, otherwise we should probably skip these as a workaround.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
