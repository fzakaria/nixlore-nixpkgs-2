From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skytemple: 1.3.2 -> 1.3.10
Date: Mon, 02 May 2022 18:21:56 +0000
Message-ID: <162931.rc863076731@nixpkgs.nixlore.dev>
In-Reply-To: <162931.r959400555@nixpkgs.nixlore.dev>
References: <162931@nixpkgs.nixlore.dev> <162931.r959400555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162931#discussion_r863076731
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -102,6 +102,7 @@ buildPythonPackage rec {
>      "test_check_timeouts_response_timeout"
>      "test_reloader_live"
>      "test_zero_downtime"
> +    "test_noisy_exceptions"

```suggestion
```

Already dealt with by https://github.com/NixOS/nixpkgs/commit/2f7893fbf69006a303ab0b61d6e857a4e00b38d2, please rebase with newest master.
