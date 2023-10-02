From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Mon, 02 Oct 2023 16:45:28 +0000
Message-ID: <258571.c1743366772@nixpkgs.nixlore.dev>
In-Reply-To: <258571@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#issuecomment-1743366772
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada `nixos-enter --root /` is not a useful test. I think @K900 wanted to know something more like what happens when you mount the file system of another system that has this patch and try to `nixos-enter` and `nixos-rebuild` it. I expect it won't work because there's no systemd running in that chroot to handle the `systemd-run`.
