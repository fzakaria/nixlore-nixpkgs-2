From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Wed, 10 Nov 2021 20:57:04 +0000
Message-ID: <121083.c965739652@nixpkgs.nixlore.dev>
In-Reply-To: <121083@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#issuecomment-965739652
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I addressed some style comments, but not the `? null` ones. I'd rather follow the pattern of the dozen+ other knobs than add two that are different or fix them all in this PR.
2. This PR now just replaces gnupg22 with gnupg23 since 2.3.3 is stable.
3. I'm testing this, please review it, I'd like to get it merged soon.
