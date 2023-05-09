From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen: Correct license
Date: Tue, 09 May 2023 03:36:04 +0000
Message-ID: <230802.c1539338851@nixpkgs.nixlore.dev>
In-Reply-To: <230802@nixpkgs.nixlore.dev>
References: <230802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230802#issuecomment-1539338851
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xenoscopic I see that in your post you mention that there might be some instructions for building the MIT only binaries. Has that been documented anywhere.

I think I'd like to move this into a `mutagen-pro` derivation, and have another derivation named `mutagen` with only the oss bits. That ways people who don't need the pro features can leverage Hydra's binary cache and avoid compiling the go code when installing mutagen.

Naming could probably be better thought out. @marsam do you have any thoughts/suggestions?
