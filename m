From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.letsencrypt: 0.2.5 -> 0.3.0
Date: Sun, 25 Jul 2021 13:44:59 +0000
Message-ID: <131333.c886204356@nixpkgs.nixlore.dev>
In-Reply-To: <131333@nixpkgs.nixlore.dev>
References: <131333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131333#issuecomment-886204356
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, we'll have to revert for now. For some reason even the `nixpkgs-review` local eval was convinced `letsencrypt` was a leaf package and didn't build any reverse deps, sorry about that.

I believe such cases should be avoided by #126934.
