From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: installer ISO is no longer bootable using ventoy after grub update
Date: Mon, 24 Jul 2023 08:36:30 +0000
Message-ID: <245101.c1647467012@nixpkgs.nixlore.dev>
In-Reply-To: <245101@nixpkgs.nixlore.dev>
References: <245101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245101#issuecomment-1647467012
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anecdotally, I've been rebuilding and booting a customized NixOS images for about 20 times throughout the last 12 months with Ventoy/EFI, and (until this commit), it has worked reliably as long as the image size stayed below 2G. Which is not relevant to the issue at hand though, as minimal is <1G.
