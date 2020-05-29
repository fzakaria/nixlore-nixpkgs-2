From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-graph-card: init at v0.9.3; mini-media-player: init at v1.8.1
Date: Fri, 29 May 2020 06:36:06 +0000
Message-ID: <89136.rc432282791@nixpkgs.nixlore.dev>
In-Reply-To: <89136.patch.bd7e29b11fef@nixpkgs.nixlore.dev>
References: <89136@nixpkgs.nixlore.dev> <89136.patch.bd7e29b11fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89136#discussion_r432282791
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/lovelaceModules/mini-media-player/package.json b/pkgs/servers/home-assistant/lovelaceModules/mini-media-player/package.json
> @@ -0,0 +1,4 @@
> +[
> +    {"mini-media-player": "git+https://github.com/kalkih/mini-media-player.git#v1.8.1" }

You should be able do drop this line into our `node-packages` file as well.
