From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peaclock: init at 0.4.3
Date: Thu, 22 Oct 2020 02:31:41 +0000
Message-ID: <101231.rc509843127@nixpkgs.nixlore.dev>
In-Reply-To: <101231.patch.c84ddc7bf448@nixpkgs.nixlore.dev>
References: <101231@nixpkgs.nixlore.dev> <101231.patch.c84ddc7bf448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101231#discussion_r509843127
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22730,6 +22730,8 @@ in
>      inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good gst-libav;
>    };
>  
> +  peaclock = callPackage ../applications/misc/peaclock { };

```suggestion
  peaclock = callPackage ../applications/misc/peaclock {
    stdenv = gccStdenv;
  };
```
