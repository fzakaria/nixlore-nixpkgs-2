From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: allow sandbox access to graphics drivers
Date: Sun, 27 Mar 2022 19:18:02 +0000
Message-ID: <165964.c1080001935@nixpkgs.nixlore.dev>
In-Reply-To: <165964@nixpkgs.nixlore.dev>
References: <165964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165964#issuecomment-1080001935
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that, but I'm wondering how this can work if VA-API access through the sandbox is supposed to be broken *in general*, rather than just under NixOS. I'd expect this to fix the problem under 97, and then for the feature to break again in 98. Is using paths not under `/usr/lib` somehow not affected by the upstream bug?

It's probably besides the point, but I dislike working around bugs without understanding the workaround, especially if it's security related. Otherwise this patch looks absolutely correct, and hopefully we can get upstream support in general. Excited to see video acceleration working - thanks for the sleuthing :)
