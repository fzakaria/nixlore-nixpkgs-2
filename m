From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtabmap: init at unstable-2022-02-07
Date: Fri, 11 Feb 2022 12:58:42 +0000
Message-ID: <158778.rc804625233@nixpkgs.nixlore.dev>
In-Reply-To: <158778.patch.4308069bf1b3@nixpkgs.nixlore.dev>
References: <158778@nixpkgs.nixlore.dev> <158778.patch.4308069bf1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158778#discussion_r804625233
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/rtabmap/default.nix b/pkgs/applications/video/rtabmap/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    owner = "introlab";
> +    repo = "rtabmap";
> +    rev = "f584f42ea423c44138aa0668b5c8eb18f2978fe2";
> +    sha256 = "sha256-xotOcaz5XrmzwEKuVEQZoeq6fEVbACK7PSUW9kULH40=";
> +  };
> +
> +  patches = [
> +    # Our Qt5 seems to be missing PrintSupport.. I think?

Doesn't seem to be the case, `qt5.qtbase.dev` does contain `include/QtPrintSupport` and `qt5.qtbase.out` contains `lib/libQt5PrintSupport.so`.
