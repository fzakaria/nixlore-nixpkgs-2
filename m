From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonelib-metal: init at 1.1.0
Date: Sun, 27 Mar 2022 14:01:27 +0000
Message-ID: <165207.rc835912225@nixpkgs.nixlore.dev>
In-Reply-To: <165207.rc832824464@nixpkgs.nixlore.dev>
References: <165207@nixpkgs.nixlore.dev> <165207.rc832824464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165207#discussion_r835912225
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tonelib-metal/default.nix b/pkgs/applications/audio/tonelib-metal/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tonelib-metal";
> +  version = "1.1.0";
> +
> +  src = fetchurl {
> +    url = "https://www.tonelib.net/download/220218/ToneLib-Metal-amd64.deb";

![image](https://user-images.githubusercontent.com/86075850/160285108-b2de28a7-9676-4abf-9e12-f000c45b3e73.png)

Well, the remaining Tonelib builds with the same link, all version programs are different, '220218' shows the release of the release as I understood, but to control the versions of the programs right with the links in any way, just for the release of fresh build, well, it is written on the site what version, you can сontrol in looking at the site. I do not understand what the problem is, all the builds once again repeat with the same reference and this is normal.
