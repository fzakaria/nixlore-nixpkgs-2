From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update all skaware packages (s6, s6-rc, execline etc)
Date: Sat, 23 Jan 2021 10:42:13 +0000
Message-ID: <110381.c765903348@nixpkgs.nixlore.dev>
In-Reply-To: <110381@nixpkgs.nixlore.dev>
References: <110381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110381#issuecomment-765903348
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we move the updates into one commit with the content of https://www.mail-archive.com/skaware@list.skarnet.org/msg01510.html as the commit description? Then add the s6-linux-init as a commit on top. Makes blaming a lot easier, and they are conceptually one bump.
