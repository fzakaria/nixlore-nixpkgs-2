From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minica: use buildGoModule
Date: Tue, 14 Jun 2022 20:42:44 +0000
Message-ID: <177408.rc897301843@nixpkgs.nixlore.dev>
In-Reply-To: <177408.patch.4aae393064b4@nixpkgs.nixlore.dev>
References: <177408@nixpkgs.nixlore.dev> <177408.patch.4aae393064b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177408#discussion_r897301843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/minica/default.nix b/pkgs/tools/security/minica/default.nix
> @@ -1,33 +1,32 @@
> [...]
>      repo = "minica";
>      rev = "v${version}";
> -    sha256 = "18518wp3dcjhf3mdkg5iwxqr3326n6jwcnqhyibphnb2a58ap7ny";
> +    sha256 = "sha256-3p6rUFFiWXhX9BBbxqWxRoyRceexvNnqcFCyNi5HoaA=";
>    };
>  
> -  ldflags = [
> -    "-X main.BuildVersion=${version}"

Missing -s -w
