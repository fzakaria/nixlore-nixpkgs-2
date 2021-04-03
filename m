From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document unwritten rule of backporting to stable
Date: Sat, 03 Apr 2021 16:44:04 +0000
Message-ID: <118222.c812891481@nixpkgs.nixlore.dev>
In-Reply-To: <118222@nixpkgs.nixlore.dev>
References: <118222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118222#issuecomment-812891481
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we don't have an explicit list currently, but it would include:
- non-breaking updates
- User applications which need to be at the latest, always (e.g. Steam, discord, slack, spotify).
- new packages

This could probably be summed up as, "If it doesn't break a build, and doesn't break a user, then it's fine to backport"
