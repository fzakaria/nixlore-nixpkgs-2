From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vr-video-player and openvr init
Date: Mon, 18 Jan 2021 12:17:32 +0000
Message-ID: <95627.rc559526550@nixpkgs.nixlore.dev>
In-Reply-To: <95627.patch.4f4acd353bf2@nixpkgs.nixlore.dev>
References: <95627@nixpkgs.nixlore.dev> <95627.patch.4f4acd353bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95627#discussion_r559526550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vr-video-player/default.nix b/pkgs/applications/video/vr-video-player/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchgit {
> +    url = "https://git.dec05eba.com/vr-video-player";
> +    rev = "9f104ba2f9ab2f05cc2d296cb1abbfd1011c6b25";
> +    sha256 = "0ayhp1sxpjd94xzzl1m1nz410al5j3hxkyzz4zcgccqnfwjbdqy0";
> +  };
> +
> +  buildInputs = [
> +    gcc

nativeBuildInputs.
