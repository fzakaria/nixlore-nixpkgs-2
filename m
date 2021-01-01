From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add documentation for emulators feature in cross infra
Date: Fri, 01 Jan 2021 06:34:32 +0000
Message-ID: <106375.c753270791@nixpkgs.nixlore.dev>
In-Reply-To: <106375@nixpkgs.nixlore.dev>
References: <106375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106375#issuecomment-753270791
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer what kinds of things would this allow in Nixpkgs? There's several instances where packages use their own build artifacts as part of the build process, which wouldn't work when cross-compiling, so could we patch them to use the emulator to complete cross-compilation?
