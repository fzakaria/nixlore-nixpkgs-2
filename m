From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-loop: init at version 0.12.2
Date: Mon, 10 May 2021 22:14:22 +0000
Message-ID: <122483.rc629717328@nixpkgs.nixlore.dev>
In-Reply-To: <122483@nixpkgs.nixlore.dev>
References: <122483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122483#discussion_r629717328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lightning-loop.nix b/pkgs/applications/blockchains/lightning-loop.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "loop";
> +    rev = "v${version}";
> +    sha256 = "1yyx9j9lxdianm0mxm8zs2yn6xglc1kb7vbcalnxss8j62zn1msm";
> +  };
> +
> +  vendorSha256 = "03z0cmn9qgcmqm8llybfn1hz1m9hx3pn18m11s3fwnay8ib00r89";
> +
> +  subPackages = ["cmd/loop" "cmd/loopd"];

```suggestion
  subPackages = [ "cmd/loop" "cmd/loopd" ];
```
