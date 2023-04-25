From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luksroot: Detaching yubikey during the process removes the passphrase
Date: Tue, 25 Apr 2023 17:04:48 +0000
Message-ID: <228141.c1522131992@nixpkgs.nixlore.dev>
In-Reply-To: <228141@nixpkgs.nixlore.dev>
References: <228141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228141#issuecomment-1522131992
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ack, assuming you mean the whole `luksroot` module itself. Indeed it would be nice to have it be generic, but that's obviously outside of the scope of this bugfix as this is just trying to prevent people from running into this issue in the future.

Anyways, adding @dasJ to list of mentioned people as he was assigned for the related PR.
