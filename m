From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM fails to boot correctly with additional drives via virtualisation.qemu.drives
Date: Wed, 26 Apr 2023 23:40:21 +0000
Message-ID: <228355.c1524206270@nixpkgs.nixlore.dev>
In-Reply-To: <228355@nixpkgs.nixlore.dev>
References: <228355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228355#issuecomment-1524206270
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there, code owner of those piece of code (for now at least).

Could I get you to test your code on NixOS 22.11 ? Then, we can slowly figure out what's the root cause. I surmise a Nix store confusion at mount time. Could you clarify you are running a macOS machine with Nix and you want an aarch64-linux NixOS VM with QEMU right?

Apologies I don't have a lot of experience with macOS, so please bear with me as I understand the whole picture.
