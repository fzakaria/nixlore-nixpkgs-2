From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Wed, 31 Mar 2021 10:54:43 +0000
Message-ID: <118093.r625147889@nixpkgs.nixlore.dev>
In-Reply-To: <118093@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#pullrequestreview-625147889
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: thanks! I'm always happy to see more modules supporting keeping secrets out of the store :)

For the `extraOptions` part, I think an [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)-style approach would be nicer, since it integrates better with the module system, though I'd defer to people who are more involved with this module on that topic. cc @ma27 :)
