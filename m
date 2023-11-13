From: "hannseman" <hannseman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 13 Nov 2023 18:55:12 +0000
Message-ID: <257525.r1727990541@nixpkgs.nixlore.dev>
In-Reply-To: <257525@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#pullrequestreview-1727990541
X-GitHub-Login: hannseman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work, really looking forward to get full support for Clevis and Tang into NixOS.

Have you considered adding support for unlocking LUKS devices directly bound to clevis where the JWE is stored in the LUKS header? This allows for not having to provide a separate key in the configuration. 

See: https://github.com/latchset/clevis/blob/master/README.md#binding-luks-volumes and https://github.com/latchset/clevis/blob/master/README.md#unlocker-clevis-command

I also added some suggestions to the documentation strings. Thanks!
