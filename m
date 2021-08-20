From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: default buildHost to localhost
Date: Fri, 20 Aug 2021 18:24:23 +0000
Message-ID: <126614.c902875966@nixpkgs.nixlore.dev>
In-Reply-To: <126614@nixpkgs.nixlore.dev>
References: <126614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126614#issuecomment-902875966
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> side question: does this subsume nixops in "stateless mode" for a single machine?

not sure, but it's restoring the previous behavior of just copying over the realised closure, instead of the drv closure
