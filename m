From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Provide an update script.
Date: Sat, 09 Jul 2022 14:55:03 +0000
Message-ID: <180827.c1179557412@nixpkgs.nixlore.dev>
In-Reply-To: <180827@nixpkgs.nixlore.dev>
References: <180827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180827#issuecomment-1179557412
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The usage of `nix hash to-sri` is a flakes command and doesn't work on stable nix.

Is there a stable nix command that can do this? If not, our best bet is probably just adding `--experimental-features nix-command`.
