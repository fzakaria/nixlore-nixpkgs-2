From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update configuration-common.nix
Date: Sat, 22 Apr 2023 19:47:44 +0000
Message-ID: <227671.c1518745989@nixpkgs.nixlore.dev>
In-Reply-To: <227671@nixpkgs.nixlore.dev>
References: <227671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227671#issuecomment-1518745989
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

* The commit message does not fit the contributors guide.
* You write jailbreak but do a dontCheck. I assume you only wanted to do doJailbreak?
* For overrides like this, we would like a comment or, better, an assert as to when we can drop it.

We can also just do `comfort-fftw = super.comfort-fftw_0_0_0_1;` with a corresponding comment `drop override when 0.0.0.1 in stackage`.
