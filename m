From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross: binary names of binutils passed to nativeBuildInputs are prefixed with "armv7l-unknown-linux-gnueabihf-"
Date: Sat, 12 Dec 2020 17:14:50 +0000
Message-ID: <106766.c743785931@nixpkgs.nixlore.dev>
In-Reply-To: <106766@nixpkgs.nixlore.dev>
References: <106766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106766#issuecomment-743785931
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended behavior. The prefixing is to indicate what type of binaries the tools *read and write* not what type of binaries the tools themselves are.
