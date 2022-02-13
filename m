From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtabmap: init at unstable-2022-02-07
Date: Sun, 13 Feb 2022 02:23:18 +0000
Message-ID: <158778.rc805229190@nixpkgs.nixlore.dev>
In-Reply-To: <158778.rc804625233@nixpkgs.nixlore.dev>
References: <158778@nixpkgs.nixlore.dev> <158778.rc804625233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158778#discussion_r805229190
X-GitHub-Login: ckiee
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

Well, I wrote that patch and comment after trying to get it to work for a decent amount of time so I don't really have a better solution to offer.. I guess the comment could go but I've already started the big rebuild for this package so that will have to wait for later probably.
