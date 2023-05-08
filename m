From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbomnix: init at 1.4.5
Date: Mon, 08 May 2023 10:45:11 +0000
Message-ID: <224993.rc1187299850@nixpkgs.nixlore.dev>
In-Reply-To: <224993.rc1179494657@nixpkgs.nixlore.dev>
References: <224993@nixpkgs.nixlore.dev> <224993.rc1179494657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224993#discussion_r1187299850
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, packageurl-python
> +, pandas
> +, requests
> +, reuse
> +, tabulate
> +}:
> +
> +python3Packages.buildPythonApplication rec {

Fixed in 8fae5ee3213024a3f498ebccbc1e94ac4a77ef8e
