From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Gaupol application
Date: Sat, 20 May 2023 13:28:07 +0000
Message-ID: <229802.rc1199612549@nixpkgs.nixlore.dev>
In-Reply-To: <229802.patch.ffb6b6078e80@nixpkgs.nixlore.dev>
References: <229802@nixpkgs.nixlore.dev> <229802.patch.ffb6b6078e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229802#discussion_r1199612549
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23945,6 +23945,8 @@ with pkgs;
>  
>    subdl = callPackage ../applications/video/subdl { };
>  
> +  gaupol = callPackage ../applications/video/gaupol { };

```suggestion
  gaupol = callPackage ../applications/video/gaupol {
    python = python39;
  };
```
