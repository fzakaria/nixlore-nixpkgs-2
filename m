From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam-acf: init at 0.1.0
Date: Thu, 16 Sep 2021 02:45:41 +0000
Message-ID: <135839.rc709710199@nixpkgs.nixlore.dev>
In-Reply-To: <135839.patch.5230d8951857@nixpkgs.nixlore.dev>
References: <135839@nixpkgs.nixlore.dev> <135839.patch.5230d8951857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135839#discussion_r709710199
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/steam-acf/default.nix b/pkgs/tools/games/steam-acf/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  cargoSha256 = "0fzlvn0sl7613hpsb7ncykmcl53dgl8rzsg317nwkj2w679q4xq6";
> +
> +  # Requires network access
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Tool to convert Steam .acf files to JSON.";

```suggestion
    description = "Tool to convert Steam .acf files to JSON";
```
