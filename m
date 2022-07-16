From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at 42.8.0.22907
Date: Sat, 16 Jul 2022 22:21:35 +0000
Message-ID: <181211.rc922726854@nixpkgs.nixlore.dev>
In-Reply-To: <181211.patch.29461af54232@nixpkgs.nixlore.dev>
References: <181211@nixpkgs.nixlore.dev> <181211.patch.29461af54232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181211#discussion_r922726854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31030,6 +31030,8 @@ with pkgs;
>  
>    webcamoid = libsForQt5.callPackage ../applications/video/webcamoid { };
>  
> +  webex = callPackage ../applications/networking/instant-messengers/webex.nix {};

```suggestion
  webex = callPackage ../applications/networking/instant-messengers/webex {};
```
place the nix file at ...../webex/default.nix
