From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Fri, 23 Jun 2023 08:18:00 +0000
Message-ID: <212930.rc1239517546@nixpkgs.nixlore.dev>
In-Reply-To: <212930.patch.e27aac08a1fd@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev> <212930.patch.e27aac08a1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#discussion_r1239517546
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchbittorrent/default.nix b/pkgs/build-support/fetchbittorrent/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  outputHash = sha256;
> +  outputHashMode = if recursiveHash then "recursive" else "flat";
> +}
> +''
> +  export CURL_CA_BUNDLE="${cacert}/etc/ca-bundle.crt"
> +  export HOME=$TMP
> +  export downloadedDirectory=$out/downloadedDirectory
> +  mkdir -p $downloadedDirectory

```suggestion
```
