From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add booster initramfs generator package
Date: Thu, 19 May 2022 06:53:25 +0000
Message-ID: <173437.c1131299221@nixpkgs.nixlore.dev>
In-Reply-To: <173437@nixpkgs.nixlore.dev>
References: <173437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173437#issuecomment-1131299221
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are currently moving towards using systemd in initrd for NixOS, but if you would like to package `booster` in Nix for inclusion in nixpkgs, a PR would be welcome. In theory we could include a NixOS option for using `booster` instead in NixOS's initrd, but I don't expect we'll be able to maintain 3 different initrd infrastructures (the old shell script infra, the new systemd infra, and a new booster infra)
