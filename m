From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu-utils: remove qemu dependency
Date: Wed, 29 Jun 2022 21:44:48 +0000
Message-ID: <179138.rc910437975@nixpkgs.nixlore.dev>
In-Reply-To: <179138.rc909236395@nixpkgs.nixlore.dev>
References: <179138@nixpkgs.nixlore.dev> <179138.rc909236395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179138#discussion_r910437975
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/utils.nix b/pkgs/applications/virtualization/qemu/utils.nix
> @@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
>      cp "${qemu}/bin/qemu-img" "$out/bin/qemu-img"

Interesting. Then I think this is ok, hoping that someone will weigh in, will merge when you ping in a few days otherwise 🙂
