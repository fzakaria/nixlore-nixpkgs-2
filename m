From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add grub-customizer
Date: Mon, 13 Jun 2022 16:42:15 +0000
Message-ID: <177537.c1154147743@nixpkgs.nixlore.dev>
In-Reply-To: <177537@nixpkgs.nixlore.dev>
References: <177537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177537#issuecomment-1154147743
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any changes made here wouldn't persist, since we override the GRUB configuration upon switching to a configuration.

See the `boot.loader.grub` options if you'd like to configure (some of) these options.

Going to close this for now. If you'd like to add more detail or suggest an alternative option or something, I'll gladly reopen it. Thanks!
