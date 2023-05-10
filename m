From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen: Correct license
Date: Wed, 10 May 2023 02:48:43 +0000
Message-ID: <230802.c1541227504@nixpkgs.nixlore.dev>
In-Reply-To: <230802@nixpkgs.nixlore.dev>
References: <230802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230802#issuecomment-1541227504
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer.  
It looks like making an OSS package here will require having some kind of CI produce the oss agents at the very least, since the derivation today downloads the agents from the mutagen releases page.

I don't know when I'm going to find the time to work on this, but the license change in this PR shouldn't be blocked on the packaging of an OSS version of mutagen.
