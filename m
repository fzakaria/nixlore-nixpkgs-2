From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (linux_testing_)bcachefs(-tools): 5.9.0-2020.11.20 -> 5.13-2021-07-08
Date: Fri, 09 Jul 2021 13:34:16 +0000
Message-ID: <123765.c877191517@nixpkgs.nixlore.dev>
In-Reply-To: <123765@nixpkgs.nixlore.dev>
References: <123765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123765#issuecomment-877191517
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I didn't express myself very clearly. 

I was referring to some of the suggested changes that I did apply (which were for things that I did not originally touch in my PR), not to the one that I did not (which is to something I introduced in the first place in my PR, and thus definitely in scope for a review).

The reason I did not adopt that last change was not because doing so would entail difficulty for me, but because it would create significant difficulty for users of NixOS - they would have to recreate the attribute to override it. This way they can just override the arguments and have the attribute generated for them.
