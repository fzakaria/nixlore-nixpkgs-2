From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-guest: Use vmware-vmblock-fuse for drag-and-drop synchronization
Date: Mon, 20 Sep 2021 21:03:36 +0000
Message-ID: <131278.c923306728@nixpkgs.nixlore.dev>
In-Reply-To: <131278@nixpkgs.nixlore.dev>
References: <131278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131278#issuecomment-923306728
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #126289 was merged after this PR was opened but before this was merged, it does not evaluate anymore:
```
error: The option `security.wrappers.vmware-user-suid-wrapper.owner' is used but not defined.
```
