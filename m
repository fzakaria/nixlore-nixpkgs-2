From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: Extend the default configuration for NixOS
Date: Tue, 11 May 2021 19:39:21 +0000
Message-ID: <122605.c839062507@nixpkgs.nixlore.dev>
In-Reply-To: <122605@nixpkgs.nixlore.dev>
References: <122605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122605#issuecomment-839062507
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this with a default configuration and `gpg --quick-generate-key` - seems to work as expected.
The implementation is far from ideal but it might be nice to have this for NixOS 21.05 (but this will only help (new) users that use `/etc/sway/config`).
@Synthetica9 @Ma27 what do you think?

@GrahamcOfBorg test sway
