From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: expand on boot
Date: Tue, 24 Aug 2021 19:58:20 +0000
Message-ID: <135568.r737632063@nixpkgs.nixlore.dev>
In-Reply-To: <135568@nixpkgs.nixlore.dev>
References: <135568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135568#pullrequestreview-737632063
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking good! I discussed this over matrix with @grahamc for some quicker back-and-forth. We discussed:
- The type of the new option
- Whether the generic systemd service can handle all zpool names (it can, see `man systemd.unit` and `man zpool create` for allowed characters

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
