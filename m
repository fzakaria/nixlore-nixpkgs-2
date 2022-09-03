From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: fix 5.65 compile on darwin
Date: Sat, 03 Sep 2022 20:59:07 +0000
Message-ID: <188561.c1236197691@nixpkgs.nixlore.dev>
In-Reply-To: <188561@nixpkgs.nixlore.dev>
References: <188561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188561#issuecomment-1236197691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just fetchpatch https://github.com/mtrojnar/stunnel/commit/d41932f6d55f639cc921007c2e180a55ef88bf00.patch and add a comment with the link to the PR. No need to wait for a merge or release.
