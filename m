From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] msbuild / omnisharp-roslyn updates
Date: Thu, 31 Dec 2020 07:53:55 +0000
Message-ID: <107977.rc550421677@nixpkgs.nixlore.dev>
In-Reply-To: <107977.patch.3898c9a35700@nixpkgs.nixlore.dev>
References: <107977@nixpkgs.nixlore.dev> <107977.patch.3898c9a35700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107977#discussion_r550421677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/msbuild/create-deps.sh b/pkgs/development/tools/build-managers/msbuild/create-deps.sh
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "$sha256";
> +  })
> +EOL
> +    done
> +
> +cat << EOL
> +]
> +EOL

```suggestion
echo -n "]"
```
