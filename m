From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.labgrid: init at 0.3.1
Date: Wed, 17 Feb 2021 13:07:54 +0000
Message-ID: <110717.c780544373@nixpkgs.nixlore.dev>
In-Reply-To: <110717@nixpkgs.nixlore.dev>
References: <110717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110717#issuecomment-780544373
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you can tell from my suggestions I can't find anything wrong with this expression.

I fixed up both suggestions and added a patch to remove the pyserial check (which uses the pyserial version and won't work for NixOS any longer, since NixOS applies the patches downstream). Thanks for the review, this should be good to go now.
