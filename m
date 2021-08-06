From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Fri, 06 Aug 2021 08:42:58 +0000
Message-ID: <132082.rc684062714@nixpkgs.nixlore.dev>
In-Reply-To: <132082.patch.55a619461421@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev> <132082.patch.55a619461421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#discussion_r684062714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nordvpn/default.nix b/pkgs/tools/networking/nordvpn/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    url = "https://repo.nordvpn.com/deb/nordvpn/debian/pool/main/nordvpn_${version}_amd64.deb";
> +    sha256 = "BNAInjJlQsYpxfUKI13oK/P6n6gpBlvgSQoJAuZ3C2M=";
> +  };
> +
> +  nativeBuildInputs = [ libxml2 autoPatchelfHook dpkg ];
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" "distPhase" ];
> +

```suggestion
```
