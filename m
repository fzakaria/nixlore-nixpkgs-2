From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nextcloud: Add davfs2 example to the VM test
Date: Sat, 23 May 2020 23:08:32 +0000
Message-ID: <88721.c633151983@nixpkgs.nixlore.dev>
In-Reply-To: <88721@nixpkgs.nixlore.dev>
References: <88721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88721#issuecomment-633151983
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, we can also skip the `_netdev` option, as `systemd-fstab-generator` knows `davfs` mounts are networked. Sweet :-)
