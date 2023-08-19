From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.1.0 -> 3.4.0
Date: Sat, 19 Aug 2023 19:38:09 +0000
Message-ID: <248414.r1585721080@nixpkgs.nixlore.dev>
In-Reply-To: <248414@nixpkgs.nixlore.dev>
References: <248414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248414#pullrequestreview-1585721080
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I guess if we want to be super pedantic, the osmscout-server commit should precede the valhalla commit, since the osmscout-server change makes it possible to use valhalla 3.4.0, but still works with valhalla 3.1.0. However, since they're both already broken, it's not super important as long as they both end up fixed when the PR is merged.

Reviewed-by: Thra11 <Thra11@users.noreply.github.com>
