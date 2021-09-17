From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeekboard: fix build with rust 1.54
Date: Fri, 17 Sep 2021 18:04:46 +0000
Message-ID: <138307.rc711254056@nixpkgs.nixlore.dev>
In-Reply-To: <138307.patch.5e792015a034@nixpkgs.nixlore.dev>
References: <138307@nixpkgs.nixlore.dev> <138307.patch.5e792015a034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138307#discussion_r711254056
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/squeekboard/default.nix b/pkgs/applications/accessibility/squeekboard/default.nix
> @@ -37,6 +38,14 @@ stdenv.mkDerivation rec {
>      sha256 = "0148ynzmapxfrlccikf20ikmi0ssbkn9fl5wi6nh6azflv50pzzn";
>    };

```suggestion

  # remove when updating from 1.14.0
```
