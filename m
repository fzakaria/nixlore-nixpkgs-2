From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request - Kopia
Date: Tue, 24 Feb 2026 04:59:53 +0000
Message-ID: <163024.c3949057496@nixpkgs.nixlore.dev>
In-Reply-To: <163024@nixpkgs.nixlore.dev>
References: <163024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163024#issuecomment-3949057496
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've temporarily moved the BTRFS and ZFS snapshot features to this [draft branch](https://github.com/efficacy38/nixpkgs/tree/subvolume-snapshot). Making the BTRFS preStart script generic enough requires more work, so I've split the changes to integrate later when I have time. Currently, this only includes the basic snapshot feature, along with backupPrepareCommand and backupCleanupCommand for custom user preparation.

I would test this module maybe one or two week, until it is stable enough, I would send a PR~
