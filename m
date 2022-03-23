From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add option to set GUI credentials
Date: Wed, 23 Mar 2022 13:11:39 +0000
Message-ID: <121811.c1076359121@nixpkgs.nixlore.dev>
In-Reply-To: <121811@nixpkgs.nixlore.dev>
References: <121811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121811#issuecomment-1076359121
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, keeping it out of the store does seem nice. Mitigating factor is that syncthing's [`gui.password`](https://docs.syncthing.net/users/config.html#config-option-gui.password) is a hash instead of just plaintext password.
