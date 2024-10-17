From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC: Touch ID and Apple Watch unlock support on macOS doesn't work
Date: Thu, 17 Oct 2024 12:37:47 +0000
Message-ID: <241103.c2419429055@nixpkgs.nixlore.dev>
In-Reply-To: <241103@nixpkgs.nixlore.dev>
References: <241103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241103#issuecomment-2419429055
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, for unlock to work the built app bundle has to be signed, which is not currently possible/implemented because it would have to happen outside of the Nix build. At least I don't think anything has changed in that regard.
