From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trafficserver: avoid builtins.readFile
Date: Wed, 22 Sep 2021 18:48:23 +0000
Message-ID: <138964.c925202571@nixpkgs.nixlore.dev>
In-Reply-To: <138964@nixpkgs.nixlore.dev>
References: <138964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138964#issuecomment-925202571
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, what I'm proposing here is the most basic solution, but not very clean.
So, if you have other ideas, maybe without including the content of the yaml encoded as Nix, do tell.
For example, does leaving the settings empty implies the upstream defauls are used or result in an error?
