From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simple-dlna-browser: Add new package
Date: Tue, 10 Jan 2023 22:17:01 +0000
Message-ID: <209769.rc1066399596@nixpkgs.nixlore.dev>
In-Reply-To: <209769.rc1065624376@nixpkgs.nixlore.dev>
References: <209769@nixpkgs.nixlore.dev> <209769.rc1065624376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209769#discussion_r1066399596
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/simple-dlna-browser/default.nix b/pkgs/tools/networking/simple-dlna-browser/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      [VLC]: https://www.videolan.org/vlc/
> +    '';
> +    homepage = "https://github.com/javier-lopez/learn/blob/master/sh/tools/simple-dlna-browser";
> +    license = lib.licenses.fair;
> +    maintainers = with lib.maintainers; [ loveisgrief ];
> +  };
> +
> +  src = pkgs.fetchgit {

Done in 9ca8ba8
