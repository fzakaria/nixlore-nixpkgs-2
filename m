From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux: kernels update 2021-07-28
Date: Fri, 06 Aug 2021 10:49:03 +0000
Message-ID: <131845.c894176063@nixpkgs.nixlore.dev>
In-Reply-To: <131845@nixpkgs.nixlore.dev>
References: <131845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131845#issuecomment-894176063
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz 4.4/4.9 are up to date, 4.14/4.19/5.10/5.4 should be updated to the latest patch-level release. Unfortunately, for 4.14-5.10 the hardened patches don't seem to exist for the latest release. Thus I guess it's best to split this PR to do 4.4/4.9, 5.12 removal in a PR we can merge right away and the rest in a draft PR to await hardened patches.
