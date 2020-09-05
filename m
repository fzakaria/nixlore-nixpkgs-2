From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "texinfo: patch cross-build in non-interactive build mode"
Date: Sat, 05 Sep 2020 16:22:32 +0000
Message-ID: <97218.c687631893@nixpkgs.nixlore.dev>
In-Reply-To: <97218@nixpkgs.nixlore.dev>
References: <97218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97218#issuecomment-687631893
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am confused over how this patch would change anything for darwin bootstrapping as `crossBuildTools` should be a `false` either way (since that is native)?
