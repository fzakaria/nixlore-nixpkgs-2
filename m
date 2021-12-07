From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Restart systemd when system.conf is changed
Date: Tue, 07 Dec 2021 13:17:23 +0000
Message-ID: <149342.c987917444@nixpkgs.nixlore.dev>
In-Reply-To: <149342@nixpkgs.nixlore.dev>
References: <149342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149342#issuecomment-987917444
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is this relevant in this case?

It's not a showstopper for this PR imho (hence the approval and "NOTE:" prefix for my comment).

> I thought the `//` should catch this issue. I'm not really keen on introducing another Perl dependency into switch-to-configuration.pl

- Setting `/unknown` in some cases seems fragile, especially if paths are compared.

- File::Spec is included with perl as a core module, and is fortunately not an additional dependency.
