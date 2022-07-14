From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsbackup: unstable-2020-09-30 -> unstable-2021-05-26
Date: Thu, 14 Jul 2022 22:02:34 +0000
Message-ID: <177207.c1184933768@nixpkgs.nixlore.dev>
In-Reply-To: <177207@nixpkgs.nixlore.dev>
References: <177207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177207#issuecomment-1184933768
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, ok! It is, with [OpenZFS on OS X](https://openzfsonosx.org/).

Thanks for your quick response. I found it helpful to know why this change was made.

I'm fairly confident zfsbackup _should_ work on MacOS, but I haven't actually used it yet. I also don't see anything about MacOS in the description or documentation of zfsbackup. It's probably fine to leave this linux only — at least until someone has tested it on a darwin platform. Perhaps this might be documented, next time there's a version bump… until I use the tool or find out I can't/shouldn't I don't feel strongly about it.
