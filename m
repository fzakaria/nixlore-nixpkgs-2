From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: default askpass programs
Date: Wed, 17 Feb 2021 05:57:57 +0000
Message-ID: <113339.c780321239@nixpkgs.nixlore.dev>
In-Reply-To: <113339@nixpkgs.nixlore.dev>
References: <113339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113339#issuecomment-780321239
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is the right way to go about handling this problem.

If I choose one or more proper full-fledged DEs, I would expect at least one of them to take precedence and not a generic askpass.

There are basically 2 "Correct(tm)" ways to do this:

1. don't set it globally, but instead source it as part of the session setup for each DE
2. have a global toggle for preferred DE. There are other applications where each DE provides their own, so being able to globally toggle which DE has the higher priority is an alternative
