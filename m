From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: force the user to set system.stateVersion
Date: Wed, 20 Dec 2023 11:33:42 +0000
Message-ID: <149877.c1864321290@nixpkgs.nixlore.dev>
In-Reply-To: <149877@nixpkgs.nixlore.dev>
References: <149877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149877#issuecomment-1864321290
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. Forcing this would be the right thing to do. But it's also going to cause a lot of pain to existing users that only have warnings so far. Maybe it's best to bunch the change with Infinisil's proposal, so it's one change instead of two.
