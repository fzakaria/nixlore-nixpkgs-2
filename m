From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: fixes for mount points
Date: Tue, 26 Jan 2021 15:16:44 +0000
Message-ID: <110825.c767612315@nixpkgs.nixlore.dev>
In-Reply-To: <110825@nixpkgs.nixlore.dev>
References: <110825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110825#issuecomment-767612315
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Links in `rambox-pro` still doesn't work for me, but this may be related to #108995 since I use `release-20.09`.

Maybe you have some other issue related to XDG then. For me the issue was that my browser was not on the FHS's path since it is symlinked in `/etc/profiles/per-user/{username}`.
