From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] saber: init at 0.3.15
Date: Wed, 16 Nov 2022 15:35:41 +0000
Message-ID: <201075.c1317211807@nixpkgs.nixlore.dev>
In-Reply-To: <201075@nixpkgs.nixlore.dev>
References: <201075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201075#issuecomment-1317211807
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see.

I wonder if it would be practical to build the entire SDK, engine and all, from source? That would have the benefit of removing the need for patchelf or any other hacks of that nature, as well as allowing us to ship pinned versions of all the tools.
