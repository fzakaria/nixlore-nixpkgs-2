From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hardware: set enableRedistributableFirmware if enableAllFirmware is set
Date: Mon, 25 Apr 2022 08:53:15 +0000
Message-ID: <163014.c1108275045@nixpkgs.nixlore.dev>
In-Reply-To: <163014@nixpkgs.nixlore.dev>
References: <163014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163014#issuecomment-1108275045
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, the manual seems unhappy. I guess we also need a defaultText.
You could make the state impossible with an assertion. But I think its better without it. Having a default should be good enough.
