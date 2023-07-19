From: "Tofixrs" <Tofixrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cant mount a ntfs drive in thunar with boot.supportedFileSystems = ["nfts"]; enabled
Date: Wed, 19 Jul 2023 11:45:32 +0000
Message-ID: <243234.c1641934666@nixpkgs.nixlore.dev>
In-Reply-To: <243234@nixpkgs.nixlore.dev>
References: <243234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243234#issuecomment-1641934666
X-GitHub-Login: Tofixrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>       * Have you tried without `boot.supportedFileSystems = ["ntfs"];`? (The only thing it does is adding `ntfs-3g`, a user space driver)
Yeah it doesnt work
Without it the mount command doesnt mount too
