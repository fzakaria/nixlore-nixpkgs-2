From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sun, 24 Oct 2021 05:52:44 +0000
Message-ID: <141883.rc735067194@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc735035041@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc735035041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r735067194
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
> @@ -0,0 +1,251 @@
> [...]
> +        sha256 = "0x8rng96h19xirn7qkz3lydal6v4vn00bcl0s3brz36dfs0z8wpg";
> +      };
> +      version = "5.212.0-alpha4";
> +    };
> +    qtwebengine =
> +      let
> +        branchName = "6.2.6";
> +        rev = "v${branchName}-lts";

yes ... in 8cafeed, i simply replaced the version 5.15.6 with 6.2.0
https://github.com/qt/qtwebkit/tags for example does not-yet exist for qt6
currently im still fighting with qtbase ^^
