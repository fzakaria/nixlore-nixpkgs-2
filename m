From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianoteq.{stage-trial,standard-trial,stage-6,stage-7}: init at 7.3.0
Date: Mon, 05 Jul 2021 15:06:45 +0000
Message-ID: <91254.c874180483@nixpkgs.nixlore.dev>
In-Reply-To: <91254@nixpkgs.nixlore.dev>
References: <91254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91254#issuecomment-874180483
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this isn't perfect. Other things that could be fixed / improved:

- Refactor to expose the functions in here so people can easily build their own packages e.g. from a local file with a different version / hash etc.
- Mac support
- LAME clashes
- LAME exports probably don't work (for the same reason, need to replace it with a nixed LAME)
- Desktop items (i.e. using `makeDesktopItem`)

If people expect this to be perfect it will likely never get merged.
But merging it does not mean development will stop, on the contrary it could mean more people using it and contributing to it to scratch their own itch (I don't have a personal need to improve any of the above tbh)

Up to you folks. I'm not likely to spend more time on this tbh.
