From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2-uefi-shell: fix build when sandboxing is disabled on x86_64-darwin
Date: Wed, 16 Nov 2022 01:07:49 +0000
Message-ID: <201095.c1316119227@nixpkgs.nixlore.dev>
In-Reply-To: <201095@nixpkgs.nixlore.dev>
References: <201095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201095#issuecomment-1316119227
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not able to reproduce the failure on either my aarch64-darwin machine under Rosetta 2 or on a native x86_64-darwin machine. I even deleted Xcode from the other machine to make sure it wasn’t being picked up accidentally when sandboxing is disabled. OfBorg shows both a failing build and a succeeding one.
