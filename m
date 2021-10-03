From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Update runtime dependencies
Date: Sun, 03 Oct 2021 13:47:15 +0000
Message-ID: <140270.c932954755@nixpkgs.nixlore.dev>
In-Reply-To: <140270@nixpkgs.nixlore.dev>
References: <140270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140270#issuecomment-932954755
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to have two versions of the toolchain, something like toolchain-minimal and toolchain-full.

The toolchain is functional without any of these deps for some purposes.

For example, I have updated my [corenix](https://git.petabyte.dev/petabyteboy/corenix) project to use the coreboot-toolchain package, and it doesn't need any additional buildInputs or nativeBuildInputs, since it builds an essentially empty coreboot image and builds the configured primary and secondary payloads in seperate derivations, some of them without using the coreboot toolchain at all.
