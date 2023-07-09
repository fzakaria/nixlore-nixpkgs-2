From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.requests-mock: 1.10.0 -> 1.11.0
Date: Sun, 09 Jul 2023 17:10:16 +0000
Message-ID: <241075.rc1257514919@nixpkgs.nixlore.dev>
In-Reply-To: <241075.rc1257497156@nixpkgs.nixlore.dev>
References: <241075@nixpkgs.nixlore.dev> <241075.rc1257497156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241075#discussion_r1257514919
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-mock/default.nix b/pkgs/development/python-modules/requests-mock/default.nix
> @@ -1,33 +1,52 @@
> [...]
> +    # Test Testtools
> +    ${python.interpreter} -m testtools.run discover
> +
> +    # Test PyTest
> +    pytest tests/pytest
> +
> +    runHook postCheck
> +  '';

Looks like that works, thank you for the suggestion.
