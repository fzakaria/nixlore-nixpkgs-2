From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix build on x86_64-darwin
Date: Sat, 08 Jul 2023 06:38:53 +0000
Message-ID: <242108.r1520661271@nixpkgs.nixlore.dev>
In-Reply-To: <242108@nixpkgs.nixlore.dev>
References: <242108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242108#pullrequestreview-1520661271
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I should also add this LGTM as an interim fix. If it gets merged to unstick the GCC build on Hydra, I include a commit to revert this hotfix in favor of the general fix.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
