From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnunet: use public $TMPDIR
Date: Mon, 16 Aug 2021 08:12:16 +0000
Message-ID: <134070.c899313717@nixpkgs.nixlore.dev>
In-Reply-To: <134070@nixpkgs.nixlore.dev>
References: <134070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134070#issuecomment-899313717
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't the sockets be moved under a more appropriate directory?
The typical place for such files would be `/run/gnunet`. You can easily manage this in systemd by setting `RuntimeDirectory=gnunet`.
