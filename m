From: "pinkisemils" <pinkisemils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad-vpn has a hardcoded path for the GUI autostart.
Date: Wed, 17 Mar 2021 10:42:03 +0000
Message-ID: <116401.c800979615@nixpkgs.nixlore.dev>
In-Reply-To: <116401@nixpkgs.nixlore.dev>
References: <116401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116401#issuecomment-800979615
X-GitHub-Login: pinkisemils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm working on the client daily, and I'm doing so on NixOS, so maybe I can help with this. Building the package might be a bit involved, since our [build script](https://github.com/mullvad/mullvadvpn-app/blob/master/build.sh) is a bit involved ,and it relies on a rust toolchain installed by `rustup`, although this could be worked around with some bash magic to just drop the `+stable` argument. I personally just have a somewhat involved `shell.nix` for building the daemon and then separate FSH environments for running electron builder, but that's because I'm also trying to build for Android and do weird debuggy stuff.
