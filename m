From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs doesn't cross-compile to non-executable hostPlatform
Date: Fri, 11 Mar 2022 12:54:16 +0000
Message-ID: <142651.c1065087483@nixpkgs.nixlore.dev>
In-Reply-To: <142651@nixpkgs.nixlore.dev>
References: <142651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142651#issuecomment-1065087483
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also running into this (the linked Discourse thread is mine). It looks like buildroot fixes this problem by compiling the build tools for the build platform first, and then using those binaries when compiling for the target platform (https://github.com/buildroot/buildroot/blob/master/package/nodejs/nodejs.mk#L105)

Do you have time to look at this, @goibhniu @gilligan @cko @marsam? I am willing to give this a shot but I'll need some pointers to get started...
