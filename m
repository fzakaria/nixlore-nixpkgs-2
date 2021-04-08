From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appgate-sdp: make package configurable
Date: Thu, 08 Apr 2021 11:22:46 +0000
Message-ID: <118678.r631274806@nixpkgs.nixlore.dev>
In-Reply-To: <118678@nixpkgs.nixlore.dev>
References: <118678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118678#pullrequestreview-631274806
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay.

I usually ask why we need a `package` option. I don't generally ask this to discourage adding the option specifically... but moreso to raise awareness that usually the PR author actually wants to use `overlays`, they just don't realize it yet.

So may I ask: what is the reason to add this option?
