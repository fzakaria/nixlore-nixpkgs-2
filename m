From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.1.9 -> 4.2.1
Date: Tue, 14 Nov 2023 20:14:55 +0000
Message-ID: <251950.rc1393217873@nixpkgs.nixlore.dev>
In-Reply-To: <251950.rc1391791372@nixpkgs.nixlore.dev>
References: <251950@nixpkgs.nixlore.dev> <251950.rc1391791372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251950#discussion_r1393217873
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
> @@ -85,15 +86,18 @@ cat > source.nix << EOF
> [...]
>      owner = "$OWNER";
>      repo = "$REPO";
>      rev = "v\${version}";
>      hash = "$HASH";
>    };
>    patches = [$PATCHES];
> +}) //
> +{

done
