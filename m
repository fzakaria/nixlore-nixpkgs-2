From: "jboyens" <jboyens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thermald: 2.3 -> 2.4.1
Date: Mon, 07 Dec 2020 18:47:55 +0000
Message-ID: <105745.c740107750@nixpkgs.nixlore.dev>
In-Reply-To: <105745@nixpkgs.nixlore.dev>
References: <105745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105745#issuecomment-740107750
X-GitHub-Login: jboyens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a bug in this PR. The `--dbus-enable` line MUST have a `\` on the end of it. Otherwise the command fails.
