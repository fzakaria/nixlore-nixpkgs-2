From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.6.10 -> 0.4.7.7
Date: Wed, 04 May 2022 14:37:25 +0000
Message-ID: <170682.c1117400401@nixpkgs.nixlore.dev>
In-Reply-To: <170682@nixpkgs.nixlore.dev>
References: <170682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170682#issuecomment-1117400401
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the fix for the AArch64 sandbox issue is now merged upstream: https://gitlab.torproject.org/tpo/core/tor/-/merge_requests/574

I don't think it's worth grabbing this, disabling the sandbox support is just fine for now, but I'm guessing it will make it into the next release.
