From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,doc: use networkmanager and nmtui on the non-graphical installer for better UX
Date: Mon, 07 Nov 2022 19:25:07 +0000
Message-ID: <199777.c1306082978@nixpkgs.nixlore.dev>
In-Reply-To: <199777@nixpkgs.nixlore.dev>
References: <199777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199777#issuecomment-1306082978
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out about `nmtui-connect` which is superior in every aspec (until `ifwifi` learns how to dynamically autocomplete).

I pivoted this PR to use `nmtui-connect` (and `nmtui` for enterprise networks), instead.
