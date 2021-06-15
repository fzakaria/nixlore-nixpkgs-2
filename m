From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ucarp: init at 1.5.2 / nixos/ucarp: init / nixos/test/ucarp: init
Date: Tue, 15 Jun 2021 15:28:49 +0000
Message-ID: <126785.c861599273@nixpkgs.nixlore.dev>
In-Reply-To: <126785@nixpkgs.nixlore.dev>
References: <126785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126785#issuecomment-861599273
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review, @aanderse.

I updated this PR once again and tried to address the issues raised by @aanderse and @markuskowa.
- Both package as well as NixOS module have a note attached regarding the potential unmaintained state of the ucarp software.
- The `mkOption` descriptions are ending with a dot.
- The redundant type hint for `vhId` was removed.
- A second `passwordFile` option was added which is mutual exclusive to `pass`.
- Both `upscript` and `downscript` are now a `path`.
