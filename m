From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] msbuild / omnisharp-roslyn updates
Date: Thu, 31 Dec 2020 14:03:12 +0000
Message-ID: <107977.rc550489486@nixpkgs.nixlore.dev>
In-Reply-To: <107977.rc550421677@nixpkgs.nixlore.dev>
References: <107977@nixpkgs.nixlore.dev> <107977.rc550421677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107977#discussion_r550489486
X-GitHub-Login: corngood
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

I thought about this, but the way it is is at least consistent with the header/entry output.  Also it's meant to have the trailing \n
