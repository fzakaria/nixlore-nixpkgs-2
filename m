From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] saber: init at 0.3.15
Date: Wed, 16 Nov 2022 15:39:32 +0000
Message-ID: <201075.c1317217428@nixpkgs.nixlore.dev>
In-Reply-To: <201075@nixpkgs.nixlore.dev>
References: <201075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201075#issuecomment-1317217428
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it would be practical to build the entire SDK, engine and all, from source? That would have the benefit of removing the need for patchelf or any other hacks of that nature, as well as allowing us to ship pinned versions of all the tools.

We should definitely do that, especially since using the SDK povided by Google implies consent with their TOS: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1314669911
