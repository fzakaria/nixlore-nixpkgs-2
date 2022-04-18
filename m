From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-cli writes absoloute executable store path to gitconfig
Date: Mon, 18 Apr 2022 02:52:37 +0000
Message-ID: <169115.c1101042216@nixpkgs.nixlore.dev>
In-Reply-To: <169115@nixpkgs.nixlore.dev>
References: <169115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169115#issuecomment-1101042216
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please report this upstream, better for it to be fixed there.

Upstream deliberately uses absoloute paths as per  cli/cli@98f1f5ec0d570a1b89cfe249cc6fff37dc6d7ab1.

> As the workaround is very simple (just edit out the store paths in `~/.gitconfig`) I really don't want to have to carry a patch or otherwise hack around it.

It remains a simple one-off workaround every user has a) find out about and b) apply manually.
