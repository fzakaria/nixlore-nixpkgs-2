From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloat: init at unstable-2022-03-31
Date: Wed, 23 Mar 2022 02:58:36 +0000
Message-ID: <162082.rc832803696@nixpkgs.nixlore.dev>
In-Reply-To: <162082.patch.221dee654805@nixpkgs.nixlore.dev>
References: <162082@nixpkgs.nixlore.dev> <162082.patch.221dee654805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162082#discussion_r832803696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bloat/default.nix b/pkgs/servers/bloat/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    longDescription = ''
> +      A lightweight web client for Pleroma and Mastodon.
> +      Does not require JavaScript to display text, images, audio and videos.
> +    '';
> +    homepage = "https://bloat.freesoftwareextremist.com";
> +    downloadPage = "https://git.freesoftwareextremist.com/bloat/";
> +    license = licenses.cc0;
> +    platforms = platforms.all;

```suggestion
```
set by buildGoModule to darwin+linux.
