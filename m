From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: update of Krita to version 5.1.5 (current is 5.1.3)
Date: Wed, 03 May 2023 18:40:54 +0000
Message-ID: <229374.c1533525523@nixpkgs.nixlore.dev>
In-Reply-To: <229374@nixpkgs.nixlore.dev>
References: <229374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229374#issuecomment-1533525523
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my opinion, if the software is released by the vendor it means that the package is stable and can be added to the stable branch.

The difference between stable channel and unstable channel in NixOS has very little to do with package being stable or not. The `nixos-22.11` stable channel is basically a snapshot of nixpkgs at Nov. 2022 + bug fixes and security fixes. That's why stable channels are stable (the package versions are stable).

> In 'unstable' in my opinion should be the latest stable and 'nightly builds'

People generally don't check-in nightly builds and unstable software into nixpkgs. Packages in nixos-unstable branch are expected to be stable upstream releases

Feel free to install krita from unstable channel as a workaround, or wait until nixos-23.05 release
