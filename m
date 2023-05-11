From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getoptions: fix build
Date: Thu, 11 May 2023 18:27:34 +0000
Message-ID: <231318.c1544484514@nixpkgs.nixlore.dev>
In-Reply-To: <231318@nixpkgs.nixlore.dev>
References: <231318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231318#issuecomment-1544484514
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, good to know where this was coming from. That said, this is also addressed in #230869 by disabling the check step alltogether (and also fixing builds for macOS). Honestly, I am not sure if shellcheck really should be ran in our test phase at all. Afterall, it's static analysis, not really functional testing of the derivation. I favor disabling it and only using upstreams testall make target. What do you think?

Well. Ignoring this specific warning solved the problem so I kinda have the inertia to keep it as is. BTW it's cool to have some extra checking.
