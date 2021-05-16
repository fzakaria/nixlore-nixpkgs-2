From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (nixos/systemd): Add Persistent for services.
Date: Sun, 16 May 2021 23:02:44 +0000
Message-ID: <123158.c841890353@nixpkgs.nixlore.dev>
In-Reply-To: <123158@nixpkgs.nixlore.dev>
References: <123158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123158#issuecomment-841890353
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah thanks, I didn't find any examples of this, I should have been looking through the unstable options instead.

Yeah, I like the idea of directly setting the service and the timer in the module. Seems like an better way to make all of the timer functionality available to a service.

I'm going to close this PR and work on implementing that instead.
