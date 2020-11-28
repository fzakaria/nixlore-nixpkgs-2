From: "ezemtsov" <ezemtsov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iconnconfig: init at 0.5.2-beta
Date: Sat, 28 Nov 2020 16:33:54 +0000
Message-ID: <99598.rc532058488@nixpkgs.nixlore.dev>
In-Reply-To: <99598.rc531806295@nixpkgs.nixlore.dev>
References: <99598@nixpkgs.nixlore.dev> <99598.rc531806295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99598#discussion_r532058488
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/iconnconfig/default.nix b/pkgs/applications/audio/iconnconfig/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "0.5.2-beta";
> +  src = fetchgit {
> +    url = "https://codeberg.org/dehnhardt/IConnConfig";
> +    rev = "v${version}";
> +    sha256 = "10g0cgqkpqgwnbjdndhmyk4h680kbmlws3mc678fmgjy75qvbfmj";
> +  };
> +
> +  PKControls = fetchgit {

I don't believe this is going to be useful as PKControls is just QT controls used in this project moved out in a separate repository. I'd expect to update it to latest master if needed, but the project is not actively maintained.
