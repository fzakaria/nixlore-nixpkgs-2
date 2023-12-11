From: "nixdrin" <nixdrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtimelog: unstable-2020-05-16 -> unstable-2023-10-05 & cleanup
Date: Mon, 11 Dec 2023 10:02:01 +0000
Message-ID: <259395.rc1422229698@nixpkgs.nixlore.dev>
In-Reply-To: <259395.rc1421793398@nixpkgs.nixlore.dev>
References: <259395@nixpkgs.nixlore.dev> <259395.rc1421793398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259395#discussion_r1422229698
X-GitHub-Login: nixdrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -178,6 +178,7 @@ mapAliases ({
>    graphite_beacon = throw "graphite_beacon was removed, because it is no longer maintained"; # added 2022-07-09
>    grappelli_safe = grappelli-safe; # added 2023-10-08
>    grpc_google_iam_v1 = grpc-google-iam-v1; # added 2021-08-21
> +  gtimelog = throw "gtimelog has been promoted to a top-level attribute"; # added 2023-10-10

Changed, thanks. I have to admit I'm not entirely sure how to test that it actually works. Hopefully some automatic check will complain if it does not :)
