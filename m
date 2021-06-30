From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyahocorasick: 1.4.0 -> 1.4.1
Date: Wed, 30 Jun 2021 18:52:54 +0000
Message-ID: <128741.c871648243@nixpkgs.nixlore.dev>
In-Reply-To: <128741@nixpkgs.nixlore.dev>
References: <128741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128741#issuecomment-871648243
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the community policy about grouping several packages update in a single PR?

I don't think that there is one. My personal view is to keep all commits together which are fixing build failures or are needed in one way or another by the packages that are re-rebuilt because of the first commit.
