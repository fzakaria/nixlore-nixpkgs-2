From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.18.0 -> 3.19.0
Date: Wed, 31 Aug 2022 22:18:18 +0000
Message-ID: <183919.c1233476693@nixpkgs.nixlore.dev>
In-Reply-To: <183919@nixpkgs.nixlore.dev>
References: <183919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183919#issuecomment-1233476693
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no new release came to be, so perhaps the bug hasn't been detected yet.
The fact that it segfaults in the passthru tests for darwin would mean it's not safe to upgrade yet.
I would like to wait for the next version unfortunately to at least have a passing test.
Someone could take this bug upstream, unfortunately I don't have time to do it at the moment.
