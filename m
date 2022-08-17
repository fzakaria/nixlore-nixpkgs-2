From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Wed, 17 Aug 2022 03:41:54 +0000
Message-ID: <161805.rc947422781@nixpkgs.nixlore.dev>
In-Reply-To: <161805.patch.9898e975af5a@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev> <161805.patch.9898e975af5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#discussion_r947422781
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    makeWrapper ${nodejs}/bin/node $out/bin/outline-server \
> +      --add-flags $build/server/index.js \
> +      --set NODE_ENV production \
> +      --set NODE_PATH $node_modules
> +
> +    makeWrapper ${nodejs}/bin/node $out/bin/outline-sequelize \
> +      --add-flags $node_modules/.bin/sequelize \

Quotes around makeWrapper parameters are required)
![image](https://user-images.githubusercontent.com/6453661/185029505-3bd4f119-2134-4a11-a8e4-448dcc825558.png)
