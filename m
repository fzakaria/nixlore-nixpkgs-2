From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building swift fails
Date: Sun, 26 Jul 2020 14:14:32 +0000
Message-ID: <93919.c663993121@nixpkgs.nixlore.dev>
In-Reply-To: <93919@nixpkgs.nixlore.dev>
References: <93919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93919#issuecomment-663993121
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems as `python2` is used for building rather than `python3`. Probably happened during experiments to declare `python = python3`.

Apart from that I'm not a swift maintainer, so if the issue is more complex, I can't help I'm afraid.
