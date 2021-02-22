From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nixos/activation-script: make scripts well-typed
Date: Mon, 22 Feb 2021 18:05:59 +0000
Message-ID: <113952.c783563283@nixpkgs.nixlore.dev>
In-Reply-To: <113952@nixpkgs.nixlore.dev>
References: <113952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113952#issuecomment-783563283
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good point, and anyone outside of NixOS that was messing with `system.activationScripts` deps would have had weird behavior based on the order of the module lists.
