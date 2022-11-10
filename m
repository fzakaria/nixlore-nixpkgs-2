From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: init
Date: Thu, 10 Nov 2022 11:37:44 +0000
Message-ID: <174975.c1310155069@nixpkgs.nixlore.dev>
In-Reply-To: <174975@nixpkgs.nixlore.dev>
References: <174975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174975#issuecomment-1310155069
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a single user, HM can be used as documented in the Wiki: https://nixos.wiki/wiki/Home_Manager#Usage_as_a_NixOS_module
However, it does make sense for computers managed by a sys-admin, where users might not have the right to delegate to the nix daemon, to setup Firefox with various set of policies dedicated to Enterprise users.
