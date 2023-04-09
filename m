From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: wire up new memtest efi binary into bootloaders
Date: Sun, 09 Apr 2023 08:14:02 +0000
Message-ID: <199663.c1501072596@nixpkgs.nixlore.dev>
In-Reply-To: <199663@nixpkgs.nixlore.dev>
References: <199663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199663#issuecomment-1501072596
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a separate issue. Memtest doesn't even support aarch64 (https://github.com/memtest86plus/memtest86plus/issues/147), so we shouldn't be allowing that option on non-x86 to begin with.
