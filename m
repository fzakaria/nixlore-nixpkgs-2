From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add PeerTube package (v3.1.0), without module
Date: Tue, 13 Apr 2021 13:03:23 +0000
Message-ID: <119319.rc612426058@nixpkgs.nixlore.dev>
In-Reply-To: <119319.rc612381969@nixpkgs.nixlore.dev>
References: <119319@nixpkgs.nixlore.dev> <119319.rc612381969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119319#discussion_r612426058
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +    cp -a * $out
> +    ln -s /tmp $out/.cache
> +  '';
> +
> +  meta = {
> +    description = "A free software to take back control of your videos";
> +
> +    longDescription = ''

k
