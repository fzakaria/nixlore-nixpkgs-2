From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Fri, 27 Oct 2023 02:48:45 +0000
Message-ID: <231951.r1492655171@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#pullrequestreview-1492655171
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this PR is not targeted for 23.11 since it is still a draft, has a merge conflict, doesn't pass CI, and the feature freeze is four days away.

Most of the commits in this PR should probably be broken out into separate PRs.  Could you please do that?  Most of them seem easily approvable assuming they pass CI (however there is a CI failure specifically related to the new triples which must be fixed).  Then this PR would be much more focused and easier to discuss without going off on side tangents.

Once you get CI passing, please check that it still passes CI if rebased on https://github.com/NixOS/nixpkgs/pull/235230.

Also:

- https://lists.gnu.org/archive/html/config-patches/2023-10/msg00005.html

Edit: apparently I had a bunch of really-ancient unsubmitted review comments which github resurrected when I submitted this review.  I have deleted those.
