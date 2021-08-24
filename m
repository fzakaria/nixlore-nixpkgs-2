From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luks: automatic tpm unlocking
Date: Tue, 24 Aug 2021 16:10:20 +0000
Message-ID: <134577.c904778507@nixpkgs.nixlore.dev>
In-Reply-To: <134577@nixpkgs.nixlore.dev>
References: <134577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134577#issuecomment-904778507
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit hesitant to add this now.

Are we sure we do use the TPM the same way `systemd-cryptenroll` uses it? So could we switch to `/etc/crypttab` and all the systemd bits if systemd ended up in initrd?
