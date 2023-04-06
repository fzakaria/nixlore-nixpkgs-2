From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meraki-cli: init at 1.5.0
Date: Thu, 06 Apr 2023 22:53:58 +0000
Message-ID: <222266.rc1160318849@nixpkgs.nixlore.dev>
In-Reply-To: <222266.rc1160303030@nixpkgs.nixlore.dev>
References: <222266@nixpkgs.nixlore.dev> <222266.rc1160303030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222266#discussion_r1160318849
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/meraki-cli/default.nix b/pkgs/tools/admin/meraki-cli/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  };
> +
> +  # requires files not in PyPI tarball
> +  disabledTests = [
> +    "TestDocVersions"
> +    "TestHelps"
> +    "TestUpgrade"
> +  ];

Done
