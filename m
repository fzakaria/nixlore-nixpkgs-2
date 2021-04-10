From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Sat, 10 Apr 2021 14:05:24 +0000
Message-ID: <119038.rc611049114@nixpkgs.nixlore.dev>
In-Reply-To: <119038@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#discussion_r611049114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/common.nix b/pkgs/applications/blockchains/bisq-desktop/common.nix
> @@ -0,0 +1,41 @@
> [...]
> +      cd $out
> +      git clone $url
> +      cd bisq
> +      git lfs install --force --local
> +      git lfs pull
> +      cp -v p2p/src/main/resources/* $out/p2p/src/main/resources/
> +      cd ..
> +      rm -rf bisq

```suggestion
      rm -r bisq
```
