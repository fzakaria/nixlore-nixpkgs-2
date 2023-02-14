From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update NDN stack to 0.8.0 and 22.12 releases
Date: Tue, 14 Feb 2023 01:14:32 +0000
Message-ID: <196434.rc1105187829@nixpkgs.nixlore.dev>
In-Reply-To: <196434.patch.b3c41de572f8@nixpkgs.nixlore.dev>
References: <196434@nixpkgs.nixlore.dev> <196434.patch.b3c41de572f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196434#discussion_r1105187829
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
> @@ -12,28 +12,28 @@
> [...]
> +    "--with-tests"
>    ];
>  
>    doCheck = false;
>    checkPhase = ''
>      runHook preCheck
> -    build/unit-tests
> +    build/unit-tests # some tests fail because of the sandbox environment

Same here.
