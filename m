From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages_rocm.llvm
Date: Tue, 08 Aug 2023 04:36:24 +0000
Message-ID: <247801.c1668894151@nixpkgs.nixlore.dev>
In-Reply-To: <247801@nixpkgs.nixlore.dev>
References: <247801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247801#issuecomment-1668894151
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings !

It looks like your nix is not configured to have sandbox build enabled, without sandbox builds are happening on /tmp and it's possible in your set something about /tmp ( I am guessing at this point ) is not right

in general its encouraged to have sandbox enabled 
https://nixos.org/manual/nixpkgs/stable/#submitting-changes-tested-with-sandbox

give this a try
