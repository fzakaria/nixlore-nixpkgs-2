From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel doesn't include diff
Date: Fri, 18 Aug 2023 00:53:12 +0000
Message-ID: <249846.c1683173794@nixpkgs.nixlore.dev>
In-Reply-To: <249846@nixpkgs.nixlore.dev>
References: <249846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249846#issuecomment-1683173794
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think with `incompatible_strict_action_env` the assumption is that you'll specify the `PATH` you need yourself. The built in one is unlikely to have all the binaries you need in all your actions. We add the ones that the actions in bazel itself and the external repositories it includes need so you can use it out of the box, but ideally that list would be as small as possible.
