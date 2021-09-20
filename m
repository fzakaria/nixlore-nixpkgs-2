From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tpm2: define group, fix after #133166
Date: Mon, 20 Sep 2021 08:34:45 +0000
Message-ID: <138600.r758371996@nixpkgs.nixlore.dev>
In-Reply-To: <138600@nixpkgs.nixlore.dev>
References: <138600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138600#pullrequestreview-758371996
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me. Most importantly, users can always enforce the `tss` user / group to have a particular UID/GID if they so desire in their own config.

I have no experience and no hardware with a TPM 1.1 so can't comment on the `tcsd` changes.

Reviewed-by: lschuermann <lschuermann@users.noreply.github.com>
