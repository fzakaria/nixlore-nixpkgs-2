From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: migrate away from ffmpeg_3
Date: Mon, 26 Apr 2021 21:30:38 +0000
Message-ID: <120705.c827159153@nixpkgs.nixlore.dev>
In-Reply-To: <120705@nixpkgs.nixlore.dev>
References: <120705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120705#issuecomment-827159153
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ardour builds and runs with regular ffmpeg.
> A new release is expected any day now, is it OK if I fix it in the PR for that?

If it is a security update, then it is better to fix it now and backpropagate to current stable releases.

If upstream Ardour sees no update in one week, update it regardless.
