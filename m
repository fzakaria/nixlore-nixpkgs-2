From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osm-cli: init at 0.1.0
Date: Thu, 06 Aug 2020 07:50:54 +0000
Message-ID: <94748.rc466212571@nixpkgs.nixlore.dev>
In-Reply-To: <94748.patch.922ffe725d21@nixpkgs.nixlore.dev>
References: <94748@nixpkgs.nixlore.dev> <94748.patch.922ffe725d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94748#discussion_r466212571
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/osm/cli/default.nix b/pkgs/applications/networking/cluster/osm/cli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorSha256 = vendorSha256;
> +
> +  src = fetchFromGitHub {
> +    owner = "openservicemesh";
> +    repo = "osm";
> +    rev = "v${version}";
> +    sha256 = sha256;

```suggestion
    inherit sha256;
    owner = "openservicemesh";
    repo = "osm";
    rev = "v${version}";
```
