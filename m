From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Mon, 07 Mar 2022 21:57:59 +0000
Message-ID: <163009.c1061178193@nixpkgs.nixlore.dev>
In-Reply-To: <163009@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#issuecomment-1061178193
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Hi! I'm trying to upstream the `nbd` service I've been using.  Could you review the changes, please?

The service isn't fancy, and it doesn't expose all the `nbd-server` options.  I think it's the minimal configuration to get the server running.
