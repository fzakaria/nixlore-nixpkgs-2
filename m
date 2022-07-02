From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu-utils: remove qemu dependency
Date: Sat, 02 Jul 2022 09:33:30 +0000
Message-ID: <179138.c1172868858@nixpkgs.nixlore.dev>
In-Reply-To: <179138@nixpkgs.nixlore.dev>
References: <179138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179138#issuecomment-1172868858
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm always a bit scared to use remove-references-to, because who knows what those references are used for.  I'd like to spend a bit of time looking into where this dependency came from before we use the nuclear option.  We should also use disallowedRequisites to ensure it doesn't come back in future.
