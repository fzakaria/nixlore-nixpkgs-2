From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable SimpleDRM in the kernel config
Date: Sat, 09 Dec 2023 17:53:34 +0000
Message-ID: <155533.c1848598448@nixpkgs.nixlore.dev>
In-Reply-To: <155533@nixpkgs.nixlore.dev>
References: <155533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155533#issuecomment-1848598448
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but this adds a new module that will cause a build failure for custom kernel configurations

Is that because you'd need to decide on DRM_SIMPLEDRM vs FB_SIMPLE somehow?

I don't know why, but it's kinda hard to follow through this discussion.
What I understand is that making DRM_SIMPLEDRM a builtin is preferred over making this a module, correct (because then we'd have to make sure we only load the module if fb_simple is not a builtin).

What I fail to read out of the previous discussion is: will we actually break hardware when replacing the builtin FB_SIMPLEFB with DRM?

And if not, what's exactly a reason not do to that considering that this is what upstream prefers us to do (from what I understood so far at least)?
