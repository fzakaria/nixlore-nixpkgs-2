From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable doesn't build on raspberry pi
Date: Mon, 01 Feb 2021 21:53:04 +0000
Message-ID: <110842.c771184481@nixpkgs.nixlore.dev>
In-Reply-To: <110842@nixpkgs.nixlore.dev>
References: <110842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110842#issuecomment-771184481
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hexop That checks out; @nyanotech reported that it was working at HEAD, but nixos-unstable has been broken for the last few days, so HEAD wasn't in the channel yet. It seems to have finally built green today, so the fix should be available in the unstable channel.

I just got the latest unstable to build on an rpi3 that hit this last week, so I think the issue can be closed.
