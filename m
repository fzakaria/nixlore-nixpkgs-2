From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sun, 08 Oct 2023 09:20:02 +0000
Message-ID: <259629.rc1349659524@nixpkgs.nixlore.dev>
In-Reply-To: <259629.patch.02d03612a6a7@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.patch.02d03612a6a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1349659524
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/libsigrok/default.nix b/pkgs/development/tools/libsigrok/default.nix
> @@ -19,16 +20,17 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libsigrok";
> -  version = "0.5.2";
> +  version = "nightly-2023-10-05";

Is there a convention on which date to choose? Author date, committer date, date when the packager last looked at the upstream repo and bumped the package?

The author date of the [commit](https://sigrok.org/gitweb/?p=libsigrok.git;a=commit;h=18baeeed7bb99f5470f04caa60e1b624207728b7) is 2023-10-05, but the committer date is 2023-10-07.
