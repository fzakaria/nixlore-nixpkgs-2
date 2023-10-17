From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: 2.10.2 -> 3.5.0, pythonPackages.pulsar: init at 3.4.1
Date: Tue, 17 Oct 2023 11:08:20 +0000
Message-ID: <243288.rc1361932880@nixpkgs.nixlore.dev>
In-Reply-To: <243288.r1682028231@nixpkgs.nixlore.dev>
References: <243288@nixpkgs.nixlore.dev> <243288.r1682028231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243288#discussion_r1361932880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-trace/default.nix b/pkgs/tools/misc/otel-trace/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "Trace";
> +    rev = version;
> +    hash = "sha256-mhPEGCu9nikRetiTO0fUj2BkEX510CGbC2hn/mXyItQ=";
> +  };
> +
> +  vendorHash = "sha256-unZMA1S9rYRlAitYmVIrNMTI1Cg0oevk2HWSoc6wLFs=";
> +
> +  preBuild = "go generate ./...";

```suggestion
  preBuild = ''
    go generate ./...
  '';
```
