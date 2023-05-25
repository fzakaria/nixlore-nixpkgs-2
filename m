From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granted: init at 0.11.1
Date: Thu, 25 May 2023 19:42:09 +0000
Message-ID: <222748.rc1205938261@nixpkgs.nixlore.dev>
In-Reply-To: <222748.patch.e4cf34add09b@nixpkgs.nixlore.dev>
References: <222748@nixpkgs.nixlore.dev> <222748.patch.e4cf34add09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222748#discussion_r1205938261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/granted/default.nix b/pkgs/tools/admin/granted/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    owner = "common-fate";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-m6cFAX8FMyv9H1IKm6meWu2yNEZz4g1Q+h2rRijYJsc=";
> +  };
> +
> +  vendorSha256 =
> +    "sha256-8BPntTgd7QqO2T3vyWXC1z5yE/ovg3D3iilnislqV30=";

```suggestion
  vendorSha256 = "sha256-8BPntTgd7QqO2T3vyWXC1z5yE/ovg3D3iilnislqV30=";
```
