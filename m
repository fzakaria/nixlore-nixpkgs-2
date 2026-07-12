From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: add /etc/alsa configuration symlink
Date: Sun, 12 Jul 2026 00:09:27 +0000
Message-ID: <183953.c4949266784@nixpkgs.nixlore.dev>
In-Reply-To: <183953@nixpkgs.nixlore.dev>
References: <183953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183953#issuecomment-4949266784
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing due to the target package, `buildFHSUserEnv`(Chroot) is [removed](https://redirect.github.com/NixOS/nixpkgs/pull/522713), while the Bubblewrap variant [binds `/etc/alsa`](https://redirect.github.com/NixOS/nixpkgs/pull/129846)
