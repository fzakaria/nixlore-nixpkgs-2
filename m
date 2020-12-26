From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Sat, 26 Dec 2020 17:23:52 +0000
Message-ID: <97553.c751376989@nixpkgs.nixlore.dev>
In-Reply-To: <97553@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#issuecomment-751376989
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a commit that automatically sets the `passwordFile` to the correct value if it is configured through the `services.mpd.credentials` option that I've added here https://github.com/NixOS/nixpkgs/pull/107508
I think it would make sense to merge that first, then I can add that commit and this PR will already include that useful feature.
