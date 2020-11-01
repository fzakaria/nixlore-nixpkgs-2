From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Sun, 01 Nov 2020 16:38:11 +0000
Message-ID: <102225.c720115779@nixpkgs.nixlore.dev>
In-Reply-To: <102225@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#issuecomment-720115779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how they work on github and gitlab, so I can't tell if it is different.

the URL scheme is just the same. github.com/NixOS could be a group or a user.

> But if other people think too it should be user and group, I'm not against it, I just think there are drawbacks.

Or the owner is prefixed with ~ or something else but adding a flag ``isGroup = true`` is the most inconvenient solution.
