From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] libGL: use headers from glvnd
Date: Mon, 05 Apr 2021 14:13:15 +0000
Message-ID: <118479.r627861240@nixpkgs.nixlore.dev>
In-Reply-To: <118479@nixpkgs.nixlore.dev>
References: <118479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118479#pullrequestreview-627861240
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall the diff and idea LGTM but I have trouble to properly review this in terms of (potential) breakages.

IMO the `libGL` and `mesa` commits should also have a description that explains the rationale, impact, etc. (like "Motivation for this change" for this PR) so that that information doesn't get lost (should be in the Git history too). Depending on how long this takes to review we could also merge (some of) the other commits independently or split them into a separate PR.
