From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon greeter crashes since NixOS 21.11 upgrade
Date: Wed, 22 Dec 2021 01:38:21 +0000
Message-ID: <151609.c999215556@nixpkgs.nixlore.dev>
In-Reply-To: <151609@nixpkgs.nixlore.dev>
References: <151609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151609#issuecomment-999215556
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmmm... I don't think there is something I can do except doing reverts to be honest... https://github.com/elementary/greeter/commit/6f18c79c780582e43039032f6926816efa82e206 is about accent color, so by any chance, have you tried Switchboard → About → Restore Default Settings → Restore Settings? ~~Yeah I guess this cannot be reproduced on a fresh VM using nixos-rebuild build-vm [[1]](https://github.com/NixOS/nixpkgs/pull/150634#issue-1079273080) (maybe?) so I actually think of state first...~~
