From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shim: init at 15.7
Date: Tue, 03 Jan 2023 17:14:40 +0000
Message-ID: <208808.c1370024095@nixpkgs.nixlore.dev>
In-Reply-To: <208808@nixpkgs.nixlore.dev>
References: <208808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208808#issuecomment-1370024095
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't just throw a VM test like that. I'd need to mock the UEFI keyring, inject that in the edk2's db from outside of qemu, and then sign the shim with that mock keyring.

I already have a test doing just that, but I need to clean things up, and upstream them piece by piece.
