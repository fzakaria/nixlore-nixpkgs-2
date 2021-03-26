From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut-bin: init at 3.33.1
Date: Fri, 26 Mar 2021 21:16:22 +0000
Message-ID: <108512.rc602590157@nixpkgs.nixlore.dev>
In-Reply-To: <108512.r622538325@nixpkgs.nixlore.dev>
References: <108512@nixpkgs.nixlore.dev> <108512.r622538325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108512#discussion_r602590157
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lossless-cut-bin/default.nix b/pkgs/applications/video/lossless-cut-bin/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    dmg = callBin ./dmg.nix;
> +    windows = callBin ./windows.nix;
> +  };
> +  meta = with lib; {
> +    description = "The swiss army knife of lossless video/audio editing";
> +    homepage = "https://mifi.no/losslesscut/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ShamrockLee ];

```suggestion
    description = "The swiss army knife of lossless video/audio editing";
    homepage = "https://mifi.no/losslesscut/";
    license = licenses.mit;
    maintainers = with maintainers; [ ShamrockLee ];
```
Why not put these into the override below, get rid of `callBin`
