From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Wed, 09 Jun 2021 14:19:46 +0000
Message-ID: <120571.c857735497@nixpkgs.nixlore.dev>
In-Reply-To: <120571@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#issuecomment-857735497
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just started implementing the same thing for restic, with `cap_dac_read_search` and `TemporaryFilesystem`. For local backups either setfacl or bindfs might be an option, but for now I'll see if I can just detect and exclude those cases.
