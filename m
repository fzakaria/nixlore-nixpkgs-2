From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: make sure hydra builds zeroad-unwrapped
Date: Tue, 10 Aug 2021 06:37:22 +0000
Message-ID: <133289.c895768310@nixpkgs.nixlore.dev>
In-Reply-To: <133289@nixpkgs.nixlore.dev>
References: <133289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133289#issuecomment-895768310
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I didn't pay enough attention at that moment.

I believe this PR will do what we want.  Instead of the explicit top-level attribute, you could simply remove `dontRecurseIntoAttrs`, in case you prefer that (not much difference to me).

`hydraPlatforms` "does not propagate", as we can see.  I wonder if we should document this property (it's contrary to `.platforms` and `.broken`) or try to change it.
