From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/pam: add fingerprint auth ordering
Date: Fri, 19 May 2023 14:57:16 +0000
Message-ID: <229803.c1554716029@nixpkgs.nixlore.dev>
In-Reply-To: <229803@nixpkgs.nixlore.dev>
References: <229803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229803#issuecomment-1554716029
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius I saw you reviewed another Pam PR, could you take a look at this?
> 
> I noticed you wanted a test included on the other PR - I'm not sure how to form an independent test for this PR that wouldn't be fluff, since it seems to be just an ordering thing. But I can write one up if you'd like.

I still need a test for any PAM PRs that I judge having the potential of breaking things (almost all of them), that's my policy.

If you can provide a test, we can proceed.
