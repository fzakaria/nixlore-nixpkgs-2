From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS sshfs Library not loaded libfuse.2.dylib
Date: Sun, 13 Feb 2022 15:26:08 +0000
Message-ID: <158673.c1038192927@nixpkgs.nixlore.dev>
In-Reply-To: <158673@nixpkgs.nixlore.dev>
References: <158673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158673#issuecomment-1038192927
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducible on different box without macFUSE installed. But you've always needed to install macFUSE on your own to use FUSE on macOS. Nix just provides stub libraries for other packages to link to.
