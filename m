From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpdump: 4.9.3 -> 4.99.0
Date: Sat, 10 Apr 2021 14:59:34 +0000
Message-ID: <119005.rc611055063@nixpkgs.nixlore.dev>
In-Reply-To: <119005.patch.da55ee488f73@nixpkgs.nixlore.dev>
References: <119005@nixpkgs.nixlore.dev> <119005.patch.da55ee488f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119005#discussion_r611055063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tcpdump/default.nix b/pkgs/tools/networking/tcpdump/default.nix
> @@ -2,21 +2,13 @@
> [...]
>      url = "http://www.tcpdump.org/release/${pname}-${version}.tar.gz";
> -    sha256 = "0434vdcnbqaia672rggjzdn4bb8p8dchz559yiszzdk0sjrprm1c";
> +    sha256 = "0hmqh2fx8rgs9v1mk3vpywj61xvkifz260q685xllxr8jmxg3wlc";
>    };
>  
> -  patches = [
> -    # Patch for CVE-2020-8037
> -    (fetchpatch {

Please remove fetchpatch from inputs.
