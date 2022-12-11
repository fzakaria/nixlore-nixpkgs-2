From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: small enhancements
Date: Sun, 11 Dec 2022 19:02:53 +0000
Message-ID: <204386.r1212741515@nixpkgs.nixlore.dev>
In-Reply-To: <204386@nixpkgs.nixlore.dev>
References: <204386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204386#pullrequestreview-1212741515
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, using the --exclude-file option is more robust than supplying each line as a CLI arg. You might also consider adding an `excludeFile` option to let users supply their own file (or maybe just keep this in `extraBackupArgs`).

Reviewed-by: i077 <i077@users.noreply.github.com>
