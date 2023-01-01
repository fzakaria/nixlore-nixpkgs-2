From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 01:08:20 +0000
Message-ID: <208483.rc1059693537@nixpkgs.nixlore.dev>
In-Reply-To: <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059693537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/fetch-github-lfs.nix b/pkgs/misc/urbit/fetch-github-lfs.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +      cat <<EOF > "$out"
> +      {"oid": "$oid", "size": $size}
> +      EOF
> +    ''));
> +
> +  downloadUrl =
> +    "https://github.com/${owner}/${repo}.git/info/lfs/objects/batch";

```suggestion
  downloadUrl = "https://github.com/${owner}/${repo}.git/info/lfs/objects/batch";
```
