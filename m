From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnunet: use public $TMPDIR
Date: Sat, 14 Aug 2021 21:48:21 +0000
Message-ID: <134070.c898962363@nixpkgs.nixlore.dev>
In-Reply-To: <134070@nixpkgs.nixlore.dev>
References: <134070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134070#issuecomment-898962363
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After merging this, the CLI utilities can be used as follows: `sudo -u gnunet sh -c 'TMPDIR=/tmp gnunet-arm -I'`
