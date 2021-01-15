From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 15 Jan 2021 22:06:49 +0000
Message-ID: <108562.rc558617886@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558617886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/wrap.sh b/pkgs/development/interpreters/octave/wrap.sh
> @@ -0,0 +1,131 @@
> [...]
> +    local pkgs="$3"
> +    local f
> +
> +    buildOctavePath "$octavePath" "$pkgs"
> +
> +    # Find all regular files in the output directory that are executable.
> +    if [ -d "$dir" ]; then
> +    find "$dir" -type f -perm -0100 -print0 | while read -d "" f; do

```suggestion
      find "$dir" -type f -perm -0100 -print0 | while read -d "" f; do
```
