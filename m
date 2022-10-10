From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediathekview: 13.8.0 -> 13.9.1
Date: Mon, 10 Oct 2022 22:36:53 +0000
Message-ID: <194125.c1273878805@nixpkgs.nixlore.dev>
In-Reply-To: <194125@nixpkgs.nixlore.dev>
References: <194125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194125#issuecomment-1273878805
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 sorry to come back to this issue, but I'd like your input if that's ok. :)

As it is now there is no way to override/add dependencies directly to the environment of the wrapped files. With wrapping this is a general issue, but when we'd derive the library path from buildInputs - like some packages do - there is at least some point the user can change it.

Is there something that would create problems to use buildInputs for wrapped scripts? Would an additional package argument like `extraLibraries` be a better idea?
