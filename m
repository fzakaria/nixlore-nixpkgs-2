From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netassert: init at 2.0.1
Date: Sun, 23 Apr 2023 20:20:02 +0000
Message-ID: <227838.rc1174637973@nixpkgs.nixlore.dev>
In-Reply-To: <227838.patch.5819fa495dde@nixpkgs.nixlore.dev>
References: <227838@nixpkgs.nixlore.dev> <227838.patch.5819fa495dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227838#discussion_r1174637973
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netassert/default.nix b/pkgs/tools/networking/netassert/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "controlplaneio";
> +    repo = "netassert";
> +    rev = "v${version}";
> +    hash = "sha256-bKfqSyG6YXrkHqja8f9R+49mdwOKM5NJuRrcKj7QDj8=";
> +  };
> +  vendorHash = "sha256-nDnSJOfEn9KieDwdNeIGFcI4m8rVU+Yaxwa+dKyNSHM=";

```suggestion

  vendorHash = "sha256-nDnSJOfEn9KieDwdNeIGFcI4m8rVU+Yaxwa+dKyNSHM=";
```
