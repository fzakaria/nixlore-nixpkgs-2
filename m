From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireless: enable PMF by default
Date: Sun, 09 Jan 2022 14:50:10 +0000
Message-ID: <154130.c1008311787@nixpkgs.nixlore.dev>
In-Reply-To: <154130@nixpkgs.nixlore.dev>
References: <154130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154130#issuecomment-1008311787
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused.

Is this blanket breakage of older stations, or will they continue working fine with networks that don't require it? Setting `pmf=1` unconditionally in there is a difficult spot for a user to revert that change locally fwiw.
