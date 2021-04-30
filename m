From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Fri, 30 Apr 2021 00:08:47 +0000
Message-ID: <119444.c829708442@nixpkgs.nixlore.dev>
In-Reply-To: <119444@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#issuecomment-829708442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, @SuperSandro2000 I hope you don't mind me pinging you after ~2weeks.

You can ping me if you have a question but it can take me a few days to answer if you are unlucky.

> I'd still like to get this PR merged and would appreciate your advice on how we can get it done 🚀 😃 Any other changes to make?

ofborg is red because something does not eval correct. I don't really know why from ofborgs log. Maybe ``nix-env -f . -qaP --show-trace`` gives something more useful?
