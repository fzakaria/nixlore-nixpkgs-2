From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Sat, 22 Jan 2022 16:48:49 +0000
Message-ID: <102512.rc790160508@nixpkgs.nixlore.dev>
In-Reply-To: <102512.rc760469925@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.rc760469925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r790160508
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "decklink";
> +  major = "12.2";
> +  version = "${major}a12";
> +
> +  src = requireFile {
> +    name = "Blackmagic_Desktop_Video_Linux_${major}.tar.gz";
> +    url = "https://www.blackmagicdesign.com/support/download/33abc1034cd54cf99101f9acd2edd93d/Linux";
> +    sha256 = "62954a18b60d9040aa4a959dff30ac9c260218ef78d6a63cbb243788f7abc05f";

In https://github.com/NixOS/nixpkgs/pull/152113/files is a script to download files from blackmagicdesign.com. Maybe that would work here too.
