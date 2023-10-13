From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] puredata: upgrade to 0.54-0 and enable darwin
Date: Fri, 13 Oct 2023 23:32:08 +0000
Message-ID: <230569.rc1358957171@nixpkgs.nixlore.dev>
In-Reply-To: <230569.patch.6e8611a7bc9f@nixpkgs.nixlore.dev>
References: <230569@nixpkgs.nixlore.dev> <230569.patch.6e8611a7bc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230569#discussion_r1358957171
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/puredata/default.nix b/pkgs/applications/audio/puredata/default.nix
> @@ -1,38 +1,61 @@
> [...]
>    pname = "puredata";
> -  version = "0.50-2";
> +  version = "0.54-0";
>  
>    src = fetchurl {
>      url = "http://msp.ucsd.edu/Software/pd-${version}.src.tar.gz";
> -    sha256 = "0dz6r6jy0zfs1xy1xspnrxxks8kddi9c7pxz4vpg2ygwv83ghpg5";
> +    sha256 = "6MFKfYV5CWxuOsm1V4LaYChIRIlx0Qcwah5SbtBFZIU=";

```suggestion
    hash = "sha256-6MFKfYV5CWxuOsm1V4LaYChIRIlx0Qcwah5SbtBFZIU=";
```
