From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] awscli: 1.19.97 -> 1.20.25
Date: Sun, 12 Sep 2021 15:56:10 +0000
Message-ID: <134862.r752173298@nixpkgs.nixlore.dev>
In-Reply-To: <134862@nixpkgs.nixlore.dev>
References: <134862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134862#pullrequestreview-752173298
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

awscli-related changes LGTM, also tested against my AWS account.

@NeQuissimus `nixopsUnstable` is python3, but nixops 1.7 is still python2. I guess it's OK to add a different `botocore` to `python2-packages.nix`. I think this should be done before merging into master.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
