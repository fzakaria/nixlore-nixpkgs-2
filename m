From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/generic: introduce shellDryRun
Date: Mon, 20 Dec 2021 03:06:31 +0000
Message-ID: <151371.c997552704@nixpkgs.nixlore.dev>
In-Reply-To: <151371@nixpkgs.nixlore.dev>
References: <151371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151371#issuecomment-997552704
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like the naming changes.
I've tried to look for reasons to not have extglob enabled but couldn't find any. I think the only downside is that people might not know about it. Perhaps we should just add something in the release notes ? (no worries if you think it's not worth it).

One other thing that jumped to mind is that probably failglob should be enabled as well. I understand that this would be breaking behavior so not for this PR, just a thought that came to mind.

So all in all, looks good to me.

Thank you for this!
