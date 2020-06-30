From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Tue, 30 Jun 2020 02:21:12 +0000
Message-ID: <91279.rc447368761@nixpkgs.nixlore.dev>
In-Reply-To: <91279.patch.2998bc1f7796@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.patch.2998bc1f7796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r447368761
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/haskell-language-server/update.sh b/pkgs/development/tools/haskell/haskell-language-server/update.sh
> @@ -0,0 +1,56 @@
> [...]
> +echo "Updating haskell-language-server from old version $hls_old_version to new version $hls_new_version."
> +echo "Running cabal2nix and outputting to ${hls_derivation_file}..."
> +
> +cabal2nix --revision "$hls_new_version" "https://github.com/haskell/haskell-language-server.git" > "$hls_derivation_file"
> +
> +# TODO: This should ideally also automatically update the docsSearchVersion
> +# from pkgs/development/haskell/configuration-nix.nix.
> +

```suggestion
```

I think this was a leftover from the `spago` updater file.
