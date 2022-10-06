From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale module: warning about strict reverse path filtering should be disable-able
Date: Thu, 06 Oct 2022 05:26:34 +0000
Message-ID: <194623.c1269334807@nixpkgs.nixlore.dev>
In-Reply-To: <194623@nixpkgs.nixlore.dev>
References: <194623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194623#issuecomment-1269334807
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah @LunNova, now I'm going to ask you for feedback - how does `ignoreReversePathFilter` sound for the option name? It's wordy but I can't think of anything much better.

`ignoreSuggestions` ? but then that hits the issue where it removes the chance for users to see / opt-out of future warnings.
