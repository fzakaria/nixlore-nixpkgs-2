From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meraki-cli: init at 1.5.0
Date: Thu, 06 Apr 2023 19:16:04 +0000
Message-ID: <222266.rc1160165270@nixpkgs.nixlore.dev>
In-Reply-To: <222266.rc1160146473@nixpkgs.nixlore.dev>
References: <222266@nixpkgs.nixlore.dev> <222266.rc1160146473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222266#discussion_r1160165270
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/meraki-cli/default.nix b/pkgs/tools/admin/meraki-cli/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    jinja2
> +    meraki
> +    rich
> +  ];
> +
> +  nativeBuildInputs = [
> +    pytestCheckHook
> +    requests-mock

It is. I'll change that.
