From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Mon, 03 Oct 2022 19:09:30 +0000
Message-ID: <191922.rc986131907@nixpkgs.nixlore.dev>
In-Reply-To: <191922.rc986126191@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.rc986126191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r986131907
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/karma/generate-dependencies.sh b/pkgs/servers/monitoring/karma/generate-dependencies.sh
> @@ -0,0 +1,32 @@
> [...]
> +    -i ./package.json \
> +    -o ./node-packages.nix \
> +    -c ./node-composition.nix \
> +    -e ./node-env.nix
> +
> +rm package-lock.json
> +
> +set +e

Pushed the change.
