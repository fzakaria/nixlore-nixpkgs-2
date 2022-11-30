From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotrue{,-supabase}: init
Date: Wed, 30 Nov 2022 15:49:56 +0000
Message-ID: <203676.rc1036143328@nixpkgs.nixlore.dev>
In-Reply-To: <203676.patch.d28784e5d3db@nixpkgs.nixlore.dev>
References: <203676@nixpkgs.nixlore.dev> <203676.patch.d28784e5d3db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203676#discussion_r1036143328
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gotrue/default.nix b/pkgs/tools/security/gotrue/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-x96+l9EBzYplGRFHsfQazSjqZs35bdXQEJv3pBuaJVo=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/netlify/gotrue/cmd.Version=${version}"

```suggestion
    "-X=github.com/netlify/gotrue/cmd.Version=${version}"
```
