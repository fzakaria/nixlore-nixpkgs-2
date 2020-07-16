From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use latest protobuf (3.12), remove overrides where possible
Date: Thu, 16 Jul 2020 23:54:46 +0000
Message-ID: <91446.c659741394@nixpkgs.nixlore.dev>
In-Reply-To: <91446@nixpkgs.nixlore.dev>
References: <91446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91446#issuecomment-659741394
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of merging as long as we can unpin tensorflow to use the latest protobuf consistently with the python libs.  It looks like the bound on 3.8 is just a lower bound, so let's go for it?
