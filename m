From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: start new peers when they are added
Date: Mon, 07 Nov 2022 11:19:57 +0000
Message-ID: <199416.c1305461469@nixpkgs.nixlore.dev>
In-Reply-To: <199416@nixpkgs.nixlore.dev>
References: <199416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199416#issuecomment-1305461469
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> instead of something like restarting wireguard-wg0.target

It's IMHO expected to tell that the service is started. Regarding the target, these are filtered from the output on purpose, see
https://github.com/NixOS/nixpkgs/blob/5ebfb030f60c29ec7b5ac8ce446f3f226d270643/nixos/modules/system/activation/switch-to-configuration.pl#L562-L578
