From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: config is seemingly garbage-collected
Date: Wed, 01 Jan 2025 19:01:08 +0000
Message-ID: <169733.c2567113181@nixpkgs.nixlore.dev>
In-Reply-To: <169733@nixpkgs.nixlore.dev>
References: <169733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169733#issuecomment-2567113181
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azrdev actually i had the same issue with an installation of a friend of mine ( nextcloud lives on an external disk there) and maybe it is worth testing in nextcloud-setup that the files were correctly created with the hint to checking `journalctl -u systemd-tmpfiles-setup -f`in case of errors
