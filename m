From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sun, 03 Jan 2021 14:10:41 +0000
Message-ID: <105910.c753623300@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-753623300
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure about having `list-generations` in `nixos-rebuild`, because it isn't strictly related to rebuilding. But on the other hand, having a seperate `nixos-list-generations` command feels a bit overkill as well, looking at the short list of existing `nixos-*` commands... On the other hand one could add parameters for formatting and so on, but I am not sure if that is really needed...

Any opinions @edolstra or others?
