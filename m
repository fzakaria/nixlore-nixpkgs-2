From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktop: init at 0.3.5
Date: Thu, 20 Apr 2023 06:11:55 +0000
Message-ID: <227199.rc1172122210@nixpkgs.nixlore.dev>
In-Reply-To: <227199.patch.67fcbcf33c93@nixpkgs.nixlore.dev>
References: <227199@nixpkgs.nixlore.dev> <227199.patch.67fcbcf33c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227199#discussion_r1172122210
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ktop/default.nix b/pkgs/applications/networking/cluster/ktop/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-IiAMmHOq69WMT2B1q9ZV2fGDnLr7AbRm1P7ACSde2FE=";
> +  ldflags = [ "-s" "-w" ];
> +
> +  postInstall = ''
> +  rm $out/bin/hack
> +  '';

```suggestion
  postInstall = ''
    rm $out/bin/hack
  '';
```
