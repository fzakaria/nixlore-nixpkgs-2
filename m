From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixosTests: fix tests that relies on an empty rootfs using a bootloader
Date: Thu, 25 May 2023 21:36:02 +0000
Message-ID: <234030.c1563534565@nixpkgs.nixlore.dev>
In-Reply-To: <234030@nixpkgs.nixlore.dev>
References: <234030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234030#issuecomment-1563534565
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`useBootLoader` does not seems like a good abstraction. Maybe we should have `useDiskImage` to create a full disk image and `useBootLoader` to actually perform the installation of the boot loader and by default enable `useDiskImage`? Anyway just a thought, nothing actionable for this PR.
