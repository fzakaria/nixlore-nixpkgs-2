From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] thunderbird, thunderbird-bin: 91.6.2 -> 91.7.0 [High security fixes]
Date: Sat, 12 Mar 2022 16:13:29 +0000
Message-ID: <163551.rc825320365@nixpkgs.nixlore.dev>
In-Reply-To: <163551.rc824939070@nixpkgs.nixlore.dev>
References: <163551@nixpkgs.nixlore.dev> <163551.rc824939070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163551#discussion_r825320365
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
> @@ -10,12 +10,12 @@ in
> [...]
> -    version = "91.6.2";
> +    version = "91.7.0";
>      application = "comm/mail";
>      binaryName = pname;
>      src = fetchurl {
>        url = "mirror://mozilla/thunderbird/releases/${version}/source/thunderbird-${version}.source.tar.xz";
> -      sha512 = "eb1cb06390694872e37830991e16d1e0bd3259cd1fedfed86fd24901f190bc9c274fc1a85cfbba01a0c9cac0d422b62a9b1062d8ba1770fd25bf99528f6df9e0";
> +      sha512 = "2afaee16f155edcb0bdb46ebe282a733cf041ec6f562aebd06f8b675e46917f6f500fcc532fc54d74f3f4b0b489a88934a2c6c304f849873de4bc2690b9056a0";

Could be discussed, but it's a matter of the auto-updater, and it doesn't seem relevant on backport commits that just cherry-pick from nixpkgs master.
