From: "DeskworkTrickster" <DeskworkTrickster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restic: Use ExecStopPost instead of ExecStartPost for the backupCleanupCommand?
Date: Tue, 19 Jul 2022 12:28:22 +0000
Message-ID: <182089.c1188991071@nixpkgs.nixlore.dev>
In-Reply-To: <182089@nixpkgs.nixlore.dev>
References: <182089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182089#issuecomment-1188991071
X-GitHub-Login: DeskworkTrickster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fast answer.
Since I'm pretty new to NixOS, I can try. :)

Is it simply changing `postStart` to `postStop` here?
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/backup/restic.nix#L315
