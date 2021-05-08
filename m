From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq2html: 20170720 -> 1.2
Date: Sat, 08 May 2021 18:51:36 +0000
Message-ID: <121241.c835470006@nixpkgs.nixlore.dev>
In-Reply-To: <121241@nixpkgs.nixlore.dev>
References: <121241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121241#issuecomment-835470006
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, and we can update it in "one week or two". 

I'm not sure how important it is to run the hooks for `installPhase` in this specific case, but I guess it wouldn't harm to add them anyway (for convenience for potential overrides, during testing for example).
