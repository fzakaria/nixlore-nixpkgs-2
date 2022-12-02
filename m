From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-static-sites-client: init at 1.0.021731
Date: Fri, 02 Dec 2022 20:34:29 +0000
Message-ID: <204145.rc1038511331@nixpkgs.nixlore.dev>
In-Reply-To: <204145.rc1038471532@nixpkgs.nixlore.dev>
References: <204145@nixpkgs.nixlore.dev> <204145.rc1038471532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204145#discussion_r1038511331
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-static-sites-client/update.sh b/pkgs/development/tools/azure-static-sites-client/update.sh
> @@ -0,0 +1,19 @@
> [...]
> +echo "" >> "$tmpdir/versions.json"
> +
> +if diff -u "$dirname/versions.json" "$tmpdir/versions.json"; then
> +  echo "versions.json still up-to-date"
> +else
> +  echo "versions.json updated"
> +  mv "$tmpdir/versions.json" "$dirname/versions.json"
> +fi

Ha, true. Thanks!
