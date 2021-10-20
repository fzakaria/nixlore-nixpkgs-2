From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/services/backup/borgbackup.nix: Add retry on fail
Date: Wed, 20 Oct 2021 11:48:08 +0000
Message-ID: <141862.c947587351@nixpkgs.nixlore.dev>
In-Reply-To: <141862@nixpkgs.nixlore.dev>
References: <141862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141862#issuecomment-947587351
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse, I think this issue warrants the increased discoverability. When you set up backups you tend to test everything works but that's not usually a very representative scenario. And while you *should* temporarily check everything's hunky dory, if you're just copying a NixOS configuration to a new machine you might assume it's all fine.

I'd appreciate another review on #99196, fwiw : )
