From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mocket: Resolve test failures
Date: Wed, 15 Feb 2023 19:22:16 +0000
Message-ID: <216511.rc1107610318@nixpkgs.nixlore.dev>
In-Reply-To: <216511.rc1107594646@nixpkgs.nixlore.dev>
References: <216511@nixpkgs.nixlore.dev> <216511.rc1107594646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216511#discussion_r1107610318
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
> @@ -72,6 +74,9 @@ buildPythonPackage rec {
>      "test_real_request_session"
>      "test_asyncio_record_replay"
>      "test_gethostbyname"
> +    "test_http_session"
> +    "test_https_session"
> +    "test_httprettish_session"

Thanks, I didn't know about that! However, I'm not sure if it's even a Darwin-specific issue anymore -see below
