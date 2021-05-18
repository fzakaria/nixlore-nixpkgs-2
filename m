From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobfuse: 1.0.2 -> 1.3.7, separately build cpplite
Date: Tue, 18 May 2021 19:24:22 +0000
Message-ID: <122976.rc634684859@nixpkgs.nixlore.dev>
In-Reply-To: <122976.rc633237128@nixpkgs.nixlore.dev>
References: <122976@nixpkgs.nixlore.dev> <122976.rc633237128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122976#discussion_r634684859
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/blobfuse/default.nix b/pkgs/tools/filesystems/blobfuse/default.nix
> @@ -1,19 +1,40 @@
> [...]
>    };
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = src_name;
> +  version = src_version;
> +
> +  src = sources;

Thanks a lot for the hints, much appreciated. I'd say that your version is better. New PR incoming, rebased to current master and squashed commits.
