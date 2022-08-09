From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: use postStop for `backupCleanupCommand`
Date: Tue, 09 Aug 2022 12:21:10 +0000
Message-ID: <182831.r1066623616@nixpkgs.nixlore.dev>
In-Reply-To: <182831@nixpkgs.nixlore.dev>
References: <182831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182831#pullrequestreview-1066623616
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I recently bumped into this issue while trying to link up my services to the restic services so a backup wont accidentally corrupt if the parent service is started.

Tested the PR on my server and it works correctly to let the cleanup command run both on completion and when an error/cancellation occurs.

Thanks!

Reviewed-by: soupglasses <soupglasses@users.noreply.github.com>
