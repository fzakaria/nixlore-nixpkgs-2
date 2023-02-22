From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xc: init at 0.0.154
Date: Wed, 22 Feb 2023 13:42:02 +0000
Message-ID: <216638.rc1114342827@nixpkgs.nixlore.dev>
In-Reply-To: <216638.patch.83a04de6ac00@nixpkgs.nixlore.dev>
References: <216638@nixpkgs.nixlore.dev> <216638.patch.83a04de6ac00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216638#discussion_r1114342827
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xc/default.nix b/pkgs/development/tools/xc/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-GJBSPO0PffGdGAHofd1crEFXJi2xqgd8Vk2/g4ff+E4=";
> +  };
> +
> +  vendorHash = "sha256-XDJdCh6P8ScSvxY55ExKgkgFQqmBaM9fMAjAioEQ0+s=";
> +
> +  doCheck = false;

Is there a reason for this? Maybe add a comment here.
