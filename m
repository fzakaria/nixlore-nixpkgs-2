From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_factorio:_1.1.32_=E2=86=92_1.1.34?=
Date: Tue, 08 Jun 2021 16:46:57 +0000
Message-ID: <125523.c856928812@nixpkgs.nixlore.dev>
In-Reply-To: <125523@nixpkgs.nixlore.dev>
References: <125523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125523#issuecomment-856928812
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't merge and also appears to break the build.

Can you show what breaks for you?  I've been unable to reproduce.

> In general, we leave the experimental build there even if it matches stable so people can just leave it in their system configs and get updated whenever there's an update (I actually have a cronjob that updates a branch with Factorio changes, but I haven't automated creating a PR for it)

I commented out the experimental channel because the script was failing on it.  Presumably, you might want to update your cronjob so it emails you failures or something.
