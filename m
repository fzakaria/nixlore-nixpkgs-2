From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libva1-minimal on unstable
Date: Sat, 11 Feb 2023 01:11:07 +0000
Message-ID: <215664.c1426551803@nixpkgs.nixlore.dev>
In-Reply-To: <215664@nixpkgs.nixlore.dev>
References: <215664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215664#issuecomment-1426551803
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pulled the package and then built the system, and then booted it, and reenabled the package and it rebuilt fine, I guess something weird about the host os leaking in to the chroot.
