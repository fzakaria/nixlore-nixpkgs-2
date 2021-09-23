From: "SkySkimmer" <SkySkimmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Thu, 23 Sep 2021 08:34:52 +0000
Message-ID: <138274.c925608375@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-925608375
X-GitHub-Login: SkySkimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something has been broken with the darwin build for a while, although previously in a different way.
eg https://github.com/NixOS/nixpkgs/runs/1959980556 (coq_8_13: 8.13.0 → 8.13.1) has no log just "This check concluded as stale."
The latest darwin success I found was on https://github.com/NixOS/nixpkgs/pull/70642 (coq_8_10: 8.10+β3 → 8.10.0)
We may note that this is before https://github.com/NixOS/nixpkgs/pull/105877#discussion_r550751319 (the specific sub-discussion may be relevant) which changed how the sources are fetched. This PR has unclear darwin status, there is a green mark for `grahamcofborg-eval-darwin` but it does not link to a check page or log so who knows what it means.
