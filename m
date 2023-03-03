From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gotosocial: init at 0.7.0
Date: Fri, 03 Mar 2023 05:55:59 +0000
Message-ID: <202110.rc1124052161@nixpkgs.nixlore.dev>
In-Reply-To: <202110.patch.0e0c87d4dbd8@nixpkgs.nixlore.dev>
References: <202110@nixpkgs.nixlore.dev> <202110.patch.0e0c87d4dbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202110#discussion_r1124052161
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotosocial/default.nix b/pkgs/servers/gotosocial/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    longDescription = ''
> +      ActivityPub social network server, written in Golang.
> +      You can keep in touch with your friends, post, read, and
> +      share images and articles. All without being tracked or
> +      advertised to! A light-weight alternative to Mastodon
> +      and Pleroma, with support for clients!
> +    '';
> +    maintainers = with maintainers; [ pbsds ];

@pbsds as a suggestion, based on your comment [here](https://github.com/NixOS/nixpkgs/pull/202110#issuecomment-1442428541) you may want to take @fleaz offer [here](https://github.com/NixOS/nixpkgs/pull/202110#issuecomment-1442033253)
