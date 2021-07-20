From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Tue, 20 Jul 2021 12:33:16 +0000
Message-ID: <130105.c883355906@nixpkgs.nixlore.dev>
In-Reply-To: <130105@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#issuecomment-883355906
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth @SuperSandro2000 I squashed the package commits together, so from my POV this is ready to merge.

Regarding the strings constant I admit it is a bit pointless as of now, eg. you will find `aether-2.0.0-dev.15` aswell as `aether-2.0.0-dev15` (dot missing). I think the project does not have some sort of formal release process and as such abstracting would probably be a waste of time right now.

If the Aether project stays alive I assume we will rework this derivation to build from source at some point anyway.
