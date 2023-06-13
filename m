From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: remove unused build inputs
Date: Tue, 13 Jun 2023 22:22:32 +0000
Message-ID: <237625.r1478140216@nixpkgs.nixlore.dev>
In-Reply-To: <237625@nixpkgs.nixlore.dev>
References: <237625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237625#pullrequestreview-1478140216
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice catch - thanks for the cleanup!
I cannot believe that we've missed this for so long... :o

I looked into the source-code out of curiosity:
- libcap: https://github.com/swaywm/sway/commit/00dfb768322adbd004f4a91a86eb1159a5136879
- pam: https://github.com/swaywm/sway/commit/ab35e0383f562b6d586e1f27a139fe3ff9f38130 + https://github.com/swaywm/sway/commit/3fca8b8d22ee51a934fa3b8704c5aee8a5de7689
- dbus: Not sure - libsystemd/sd-bus have been used for quite a while... (README cleanup in https://github.com/swaywm/sway/commit/842a555a2fe12249e7b3e07565d6f89fed8c61f8)

Reviewed-by: primeos <primeos@users.noreply.github.com>
