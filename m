From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to initialize nvidia nvml : Driver/library version mismatch
Date: Sun, 20 Sep 2020 20:16:58 +0000
Message-ID: <98328.c695831139@nixpkgs.nixlore.dev>
In-Reply-To: <98328@nixpkgs.nixlore.dev>
References: <98328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98328#issuecomment-695831139
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can probably be fixed by overriding `nvidia_x11` to point at `boot.kernelPackages.nvidiaPackages.legacy_390`
