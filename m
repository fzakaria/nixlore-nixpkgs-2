From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasktimer: init at 1.9.4
Date: Sat, 23 Jul 2022 07:21:41 +0000
Message-ID: <157912.rc928090630@nixpkgs.nixlore.dev>
In-Reply-To: <157912.patch.a4c8d1308d80@nixpkgs.nixlore.dev>
References: <157912@nixpkgs.nixlore.dev> <157912.patch.a4c8d1308d80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157912#discussion_r928090630
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tasktimer/default.nix b/pkgs/applications/misc/tasktimer/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-M88JzcK9HwHeWbQ0McbCF1rIEiKnwh08oEoRck4A/Ho=";
> +  };
> +
> +  vendorSha256 = "sha256-VSrZIM4CnU1AIJs/wDyLxcBd3cGRvpmSD+SYduO7Nlk=";
> +
> +  postInstall = ''
> +    mv $out/bin/tasktimer $out/bin/tt

I don't think it's recommended to change the name of the binary.
