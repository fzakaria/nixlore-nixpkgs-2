From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obb: switch to fetchFromGitHub and passthru.tests
Date: Wed, 05 Jan 2022 13:48:02 +0000
Message-ID: <153601.r844616424@nixpkgs.nixlore.dev>
In-Reply-To: <153601@nixpkgs.nixlore.dev>
References: <153601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153601#pullrequestreview-844616424
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am still not convinced that using a clear hack just to make tests pass is better than using `installCheckPhase` in this case, however since it is in docs I think it is fair.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
