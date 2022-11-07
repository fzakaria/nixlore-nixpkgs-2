From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpmcore: patch trustedprefixes
Date: Mon, 07 Nov 2022 22:47:26 +0000
Message-ID: <191822.c1306329567@nixpkgs.nixlore.dev>
In-Reply-To: <191822@nixpkgs.nixlore.dev>
References: <191822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191822#issuecomment-1306329567
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested in QEMU. `partitionmanager` now is able to create partition table or format partitions. But it fails with following messages when creating a new partition, even with "unformatted" type. I'm able to create the partition manually using `sudo sfdisk /dev/sda`.

Thought it could be since partitionmanager and kpmcore are out of sync in nixpkgs at the moment, but it worked when installed on my laptop, so not sure what that error could be. Are both `partition-manager` and `libsForQt5.kpmcore` in `environment.systemPackages`?
