From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is GRUB enabled by default?
Date: Sun, 01 May 2022 14:13:24 +0000
Message-ID: <171133.c1114250068@nixpkgs.nixlore.dev>
In-Reply-To: <171133@nixpkgs.nixlore.dev>
References: <171133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171133#issuecomment-1114250068
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>and just throw an error if a bootloader is required but none are enabled.

How would you go on about doing that?
Gonna submit a PR removing all the ``boot.loader.grub.enable = false`` and changing the default to false, etc.
