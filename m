From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godu: init at 1.3.0
Date: Tue, 25 Aug 2020 15:07:51 +0000
Message-ID: <96282.rc476523450@nixpkgs.nixlore.dev>
In-Reply-To: <96282.patch.128e0ec04b84@nixpkgs.nixlore.dev>
References: <96282@nixpkgs.nixlore.dev> <96282.patch.128e0ec04b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96282#discussion_r476523450
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/godu/default.nix b/pkgs/tools/misc/godu/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "1fp8iq4x0qiswksznnd6qh7c6g5pwglzz6ga11a7vgic0201wsvb";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/viktomas/godu";
> +    description = "Simple golang utility helping to discover large files/folders.";

Description should not end with a period.

```suggestion
    description = "Simple golang utility helping to discover large files/folders";
```
