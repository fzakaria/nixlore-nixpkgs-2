From: "SrTobi" <SrTobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: implements GRUB_SAVEDEFAULT feature
Date: Sat, 16 Jan 2021 10:01:35 +0000
Message-ID: <109302.c761537362@nixpkgs.nixlore.dev>
In-Reply-To: <109302@nixpkgs.nixlore.dev>
References: <109302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109302#issuecomment-761537362
X-GitHub-Login: SrTobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I tried it with a virtual machine and it works. Also tried it with grub legacy there, and even though I couldn't get grub legacy to  boot (because nixos-rebuild would fail with multiple errors) the `menu.lst` that was created looked exactly as in the documentation.
