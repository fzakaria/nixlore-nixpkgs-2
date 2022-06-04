From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: Require a stateVersion
Date: Sat, 04 Jun 2022 22:05:19 +0000
Message-ID: <176295.c1146692519@nixpkgs.nixlore.dev>
In-Reply-To: <176295@nixpkgs.nixlore.dev>
References: <176295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176295#issuecomment-1146692519
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are a bunch more instances of `eval-config` being run all over the nixos tree, eg in the gnome installer and a bunch of hydra jobs. those will all need adjusting as well. not sure that's all though, there may be hidden instances lurking.
