From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos services.xserver.displayManager.session: drop type
Date: Tue, 22 Mar 2022 19:49:56 +0000
Message-ID: <164895.c1075571000@nixpkgs.nixlore.dev>
In-Reply-To: <164895@nixpkgs.nixlore.dev>
References: <164895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164895#issuecomment-1075571000
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OMG no... a type-less option is not allowed now?

Glad it's working, that's the goal of https://github.com/NixOS/nixpkgs/pull/162271 :)

This reversal looks good for now. While `types.attrs` isn't very good and will be deprecated in the future, we can defer the decision for the correct type until then.
