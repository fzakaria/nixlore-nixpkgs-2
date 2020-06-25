From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: Add rclone options
Date: Thu, 25 Jun 2020 09:04:02 +0000
Message-ID: <91424.c649404506@nixpkgs.nixlore.dev>
In-Reply-To: <91424@nixpkgs.nixlore.dev>
References: <91424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424#issuecomment-649404506
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe we want to prefix PATH with `${rclone}/bin`, like we do with `borg` and `${openssh}/bin`.

I'd prefer that approach, as it wouldn't require users to also have `rclone` in their `$PATH` to be able to mount or restore things with restic.
