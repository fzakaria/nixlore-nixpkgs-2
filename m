From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbswitch: unbreak on 5.18
Date: Mon, 30 May 2022 14:39:15 +0000
Message-ID: <175162.rc884896859@nixpkgs.nixlore.dev>
In-Reply-To: <175162.patch.c95fff781f8c@nixpkgs.nixlore.dev>
References: <175162@nixpkgs.nixlore.dev> <175162.patch.c95fff781f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175162#discussion_r884896859
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bbswitch/default.nix b/pkgs/os-specific/linux/bbswitch/default.nix
> @@ -13,18 +14,14 @@ stdenv.mkDerivation {
> [...]
>    patches = [
>      (fetchpatch {
> -      url = "https://github.com/Bumblebee-Project/bbswitch/pull/102.patch";
> -      sha256 = "1lbr6pyyby4k9rn2ry5qc38kc738d0442jhhq57vmdjb6hxjya7m";
> -    })
> -    (fetchpatch {
> -      url = "https://github.com/Bumblebee-Project/bbswitch/pull/196.patch";
> -      sha256 = "02ihy3piws7783qbm9q0mb9s18ipn5ckdy1iar74xn31qjrsn99n";

Were these patches applied upstream?  If so, would be good to mention that in your commit message.
