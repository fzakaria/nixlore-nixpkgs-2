From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyperspace-cli doesn't build
Date: Tue, 26 Apr 2022 22:13:09 +0000
Message-ID: <142196.c1110301854@nixpkgs.nixlore.dev>
In-Reply-To: <142196@nixpkgs.nixlore.dev>
References: <142196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142196#issuecomment-1110301854
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't seem to reproduce this on master; builds fine.

You are right. It's building for me too.

We should remove `meta.broken = true`.
