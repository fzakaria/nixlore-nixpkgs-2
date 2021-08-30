From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Mon, 30 Aug 2021 09:59:19 +0000
Message-ID: <136101.rc698355975@nixpkgs.nixlore.dev>
In-Reply-To: <136101.patch.0b2d9625c20c@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev> <136101.patch.0b2d9625c20c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#discussion_r698355975
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/default.nix b/pkgs/applications/editors/oni2/default.nix
> @@ -0,0 +1,273 @@
> [...]
> +    url =
> +      "https://github.com/onivim/oni2/blob/master/Outrun-Labs-EULA-v1.1.md";
> +    free = false;
> +  };
> +  version = "0.5.7";
> +  rev = "v0.5.7";
> +  sha256 = "NlN0Ntdwtx5XLjd1ltUzv/bjmJQR5eyRqtmicppP6YU=";
> +  fetchDepsSha256 = "k7G6jPJfxCCSuSucPfiXljCVJhmjl/BxWMCEjv2tfhA=";

Got hash mismatch.
```suggestion
  fetchDepsSha256 = "qxQ7Dznxqv6yqMaXyWqkCN8cwlU/BY8jL3HHF486OEw=";
```
Perhaps this should be `qxQ7Dznxqv6yqMaXyWqkCN8cwlU/BY8jL3HHF486OEw=`?
When in doubt, try changing 1 char of the hash in your machine and see if it spits the hash above.
