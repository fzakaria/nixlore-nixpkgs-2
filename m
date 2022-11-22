From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 16.2.3 -> 17.0.0 and support macOS guests
Date: Tue, 22 Nov 2022 12:49:08 +0000
Message-ID: <200664.rc1029286843@nixpkgs.nixlore.dev>
In-Reply-To: <200664.rc1020176146@nixpkgs.nixlore.dev>
References: <200664@nixpkgs.nixlore.dev> <200664.rc1020176146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200664#discussion_r1029286843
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

```
, enableMacOSGuests ? false, fetchFromGitHub, gnutar, python2, unzip
```

Is this more what you would expect?
