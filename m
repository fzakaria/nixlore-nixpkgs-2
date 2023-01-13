From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] larynx: init at 0.0.2
Date: Fri, 13 Jan 2023 00:16:48 +0000
Message-ID: <210303.rc1068794549@nixpkgs.nixlore.dev>
In-Reply-To: <210303.patch.fce5291adb12@nixpkgs.nixlore.dev>
References: <210303@nixpkgs.nixlore.dev> <210303.patch.fce5291adb12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210303#discussion_r1068794549
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/espeak-phonemizer/default.nix b/pkgs/development/python-modules/espeak-phonemizer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    })
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {

maintainers missing
