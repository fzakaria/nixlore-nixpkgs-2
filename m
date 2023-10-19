From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireshark: 4.0.8 -> 4.0.10 + refactor
Date: Thu, 19 Oct 2023 10:58:19 +0000
Message-ID: <259148.r1687357105@nixpkgs.nixlore.dev>
In-Reply-To: <259148@nixpkgs.nixlore.dev>
References: <259148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259148#pullrequestreview-1687357105
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

While I personally associate the term refactoring with a more fundamental change of the code (I'd call such a patch reformat / restructure at most), that's mostly nitpicking.
Since we still have a CVE to fix and this is tested by multiple folks (myself included), I'll merge now.

Will also add the backport label here: the change of order of attributes is non-breaking and we have two patch-level releases only (with the latter one fixing a regression from the first one), so IMHO this can be backported as-is.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
