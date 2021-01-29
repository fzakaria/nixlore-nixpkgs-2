From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.npyscreen: init at 4.10.5
Date: Fri, 29 Jan 2021 16:08:55 +0000
Message-ID: <111157.c769896454@nixpkgs.nixlore.dev>
In-Reply-To: <111157@nixpkgs.nixlore.dev>
References: <111157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111157#issuecomment-769896454
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue here is that the last release of `npyscreen` was made over 5 years ago.

If it's a dependency of something else then the upstream of the consumers should be poked to migrate to `urwid` or `Python Prompt Toolkit` which are both active projects.
