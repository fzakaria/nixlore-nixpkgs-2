From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mount: update to add support for LUKS2
Date: Fri, 27 Nov 2020 18:12:28 +0000
Message-ID: <100552.rc531722291@nixpkgs.nixlore.dev>
In-Reply-To: <100552.patch.69f59900308a@nixpkgs.nixlore.dev>
References: <100552@nixpkgs.nixlore.dev> <100552.patch.69f59900308a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100552#discussion_r531722291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_mount/default.nix b/pkgs/os-specific/linux/pam_mount/default.nix
> @@ -1,11 +1,12 @@
> [...]
> -  name = "pam_mount-2.16";
> +  name = "pam_mount-2.16-g40b6f2f";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/pam-mount/pam_mount/2.16/${name}.tar.xz";
> -    sha256 = "1rvi4irb7ylsbhvx1cr6islm2xxw1a4b19q6z4a9864ndkm0f0mf";
> +  src = fetchgit {
> +    url    = "git://git.code.sf.net/p/pam-mount/pam-mount";

```suggestion
    url    = "git.code.sf.net/p/pam-mount/pam-mount";
```
