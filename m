From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luks: automatic tpm unlocking
Date: Sun, 22 Aug 2021 18:08:24 +0000
Message-ID: <134577.c903308043@nixpkgs.nixlore.dev>
In-Reply-To: <134577@nixpkgs.nixlore.dev>
References: <134577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134577#issuecomment-903308043
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cwyc reading through http://0pointer.net/blog/unlocking-luks2-volumes-with-tpm2-fido2-pkcs11-security-hardware-on-systemd-248.html, could we also use `systemd-cryptenroll` (depends on https://github.com/NixOS/nixpkgs/pull/131618) for this?
