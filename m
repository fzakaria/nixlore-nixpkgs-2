From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 16.2.3 -> 17.0.0 and support macOS guests
Date: Tue, 22 Nov 2022 12:39:25 +0000
Message-ID: <200664.rc1029277666@nixpkgs.nixlore.dev>
In-Reply-To: <200664.rc1020176146@nixpkgs.nixlore.dev>
References: <200664@nixpkgs.nixlore.dev> <200664.rc1020176146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200664#discussion_r1029277666
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -21,11 +22,15 @@
>  , libX11
>  , libXi
>  , kmod
> +, python2 ? enableMacOSGuests

@symphorien Ah good catch - what would you suggest as a resolution to this?

The patcher script mentions that it requires python2 - personally I think we could probably use python3 - may verify this.
