From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotrue{,-supabase}: init
Date: Wed, 30 Nov 2022 15:50:11 +0000
Message-ID: <203676.rc1036143649@nixpkgs.nixlore.dev>
In-Reply-To: <203676.patch.d28784e5d3db@nixpkgs.nixlore.dev>
References: <203676@nixpkgs.nixlore.dev> <203676.patch.d28784e5d3db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203676#discussion_r1036143649
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gotrue/supabase.nix b/pkgs/tools/security/gotrue/supabase.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-uchgHxUczb4IIUkUdHWyeXWr2LXda6eWwjQxUBcPDoA=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/netlify/gotrue/utilities.Version=${version}"

```suggestion
    "-X=github.com/netlify/gotrue/utilities.Version=${version}"
```
