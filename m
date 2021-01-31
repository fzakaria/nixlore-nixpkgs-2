From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix zfs legacy mount
Date: Sun, 31 Jan 2021 15:07:45 +0000
Message-ID: <111375.c770396646@nixpkgs.nixlore.dev>
In-Reply-To: <111375@nixpkgs.nixlore.dev>
References: <111375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111375#issuecomment-770396646
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I simply ran 
```bash
nix-shell -p nixpkgs-review --run "nixpkgs-review pr --no-shell --post-result 111375"
```

EDIT: I checked the store path and indeed, the patch header seems to be missing.  Instead of a patch I only got a diff, so this might be a problem on GitHub's side.  I'm deleting the store paths right now and then retry.
