From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Mon, 16 Oct 2023 19:21:46 +0000
Message-ID: <241534.c1765131894@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1765131894
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I understand this correctly, but it might be misleading.

Oh, the mountpoint is defined but has 'noauto' and the directory is missing. Cool! You are right that this depends on the setup as well, I mostly use SD images.

Still the firmware update mechanism would be nice.
