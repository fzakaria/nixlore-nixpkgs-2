From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-ls: init at 0.67.0
Date: Sun, 17 Jan 2021 21:33:41 +0000
Message-ID: <107424.rc559241558@nixpkgs.nixlore.dev>
In-Reply-To: <107424.rc558841507@nixpkgs.nixlore.dev>
References: <107424@nixpkgs.nixlore.dev> <107424.rc558841507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107424#discussion_r559241558
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-ls/jdt-ls-wrapper.sh b/pkgs/development/tools/jdt-ls/jdt-ls-wrapper.sh
> @@ -0,0 +1,73 @@
> [...]
> +    -Declipse.application=org.eclipse.jdt.ls.core.id1 \
> +    -Dosgi.bundles.defaultStartLevel=4 \
> +    -Declipse.product=org.eclipse.jdt.ls.core.product \
> +    -jar @launcher@ \
> +    --add-modules=ALL-SYSTEM \
> +    --add-opens java.base/java.util=ALL-UNNAMED \
> +    --add-opens java.base/java.lang=ALL-UNNAMED \
> +    "$log_level" \

You are right, fixing it
