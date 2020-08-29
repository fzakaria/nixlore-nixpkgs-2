From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "systemd: build with cryptsetup and cryptsetup-generators"
Date: Sat, 29 Aug 2020 17:39:25 +0000
Message-ID: <96575.c683320727@nixpkgs.nixlore.dev>
In-Reply-To: <96575@nixpkgs.nixlore.dev>
References: <96575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96575#issuecomment-683320727
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Merge conflicts already?

It seems `staging-next` ended up in master, which included a systemd bump and some refactor of the derivation. However, I'm not very keen on reverting this. There's the whole `systemd-cryptsetup-generator` derivation, which would need to be brought back as well.

I started some investigation, will comment in the original issue.
