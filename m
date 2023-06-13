From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tanidvr: init at 1.4.1
Date: Tue, 13 Jun 2023 19:09:27 +0000
Message-ID: <221087.rc1228585214@nixpkgs.nixlore.dev>
In-Reply-To: <221087.patch.da83e7667ee5@nixpkgs.nixlore.dev>
References: <221087@nixpkgs.nixlore.dev> <221087.patch.da83e7667ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221087#discussion_r1228585214
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/tanidvr/default.nix b/pkgs/applications/video/tanidvr/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/tanidvr/TaniDVR/${pname}-${version}/${pname}-${version}.tar.bz2";
> +    sha256 = "0irwwf6mb72n3y4xcrl3s081nbnldvdlc6ypjqxa4p32c1d0g6ql";
> +  };
> +
> +  meta = {
> +    description = "TaniDVR is a CLI tool for managing and capturing video from Linux-based OEM surveillance DVRs which use DVR-IP protocol";
> +    homepage = "https://sourceforge.net/projects/tanidvr";

```suggestion
    homepage = "https://tanidvr.sourceforge.net";
```
