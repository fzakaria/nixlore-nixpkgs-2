From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol: use gitlab source, clean up
Date: Tue, 19 Oct 2021 22:25:49 +0000
Message-ID: <142236.c947151741@nixpkgs.nixlore.dev>
In-Reply-To: <142236@nixpkgs.nixlore.dev>
References: <142236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142236#issuecomment-947151741
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't there a case to be made for security?
The same reason why nixpkgs prefers from source over pre-compiled binaries.  
It's an additional attack surface where people could include code that's not in the actual code-base; since reproducibility of the resulting tarball cannot be confirmed over different distros (read: program versions) anyways. 

That's just my two cents, it seems like this is common practice so there's probably little reason to worry - and an incredibly nitpicking issue from me :smile:
