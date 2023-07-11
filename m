From: "fwc" <fwc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enochecker-test: init at 0.9.0
Date: Tue, 11 Jul 2023 08:55:55 +0000
Message-ID: <237770.rc1259430195@nixpkgs.nixlore.dev>
In-Reply-To: <237770.rc1233404793@nixpkgs.nixlore.dev>
References: <237770@nixpkgs.nixlore.dev> <237770.rc1233404793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237770#discussion_r1259430195
X-GitHub-Login: fwc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/enochecker-test/default.nix b/pkgs/development/tools/enochecker-test/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    enochecker-core
> +    exceptiongroup
> +    idna
> +    iniconfig
> +    jsons
> +    packaging
> +    pluggy
> +    pytest

As far as I understand, `pytest` has to be propagated since it is [imported by `enochecker-test`](https://github.com/enowars/enochecker_test/blob/017df167a74f114b26a9cacd6685ceb3127ef324/enochecker_test/main.py#L7).
