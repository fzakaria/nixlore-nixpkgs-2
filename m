From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitlbee: added bitlbee to bitlbee group
Date: Mon, 04 Oct 2021 11:31:25 +0000
Message-ID: <139765.c933394731@nixpkgs.nixlore.dev>
In-Reply-To: <139765@nixpkgs.nixlore.dev>
References: <139765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139765#issuecomment-933394731
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you mark the reserved uid/gids as unused?
See `nixos/modules/misc/ids.nix` line 51 and 371.
