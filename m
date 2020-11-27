From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iconnconfig: init at 0.5.2-beta
Date: Fri, 27 Nov 2020 23:24:28 +0000
Message-ID: <99598.rc531806295@nixpkgs.nixlore.dev>
In-Reply-To: <99598.patch.553cf9640681@nixpkgs.nixlore.dev>
References: <99598@nixpkgs.nixlore.dev> <99598.patch.553cf9640681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99598#discussion_r531806295
X-GitHub-Login: SuperSandro2000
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

is this useful outside this package? How is it going to be updated?
