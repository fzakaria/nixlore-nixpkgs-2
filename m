From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 22:52:11 +0000
Message-ID: <121713.c835557021@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835557021
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. I have reduced the get-report script to only 2 queries. It runs in under 5 minutes now.

Thanks everyone for the feedback. I feel much better about this now.
While this is still not perfect I think running this script every few days by one person won’t affect hydra too much.

I have set a user agent that is hopefully easily understandable.
