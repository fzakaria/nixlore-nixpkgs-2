From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memray: init at 1.2.0
Date: Fri, 12 Aug 2022 08:50:13 +0000
Message-ID: <186184.rc944251108@nixpkgs.nixlore.dev>
In-Reply-To: <186184.rc944109160@nixpkgs.nixlore.dev>
References: <186184@nixpkgs.nixlore.dev> <186184.rc944109160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186184#discussion_r944251108
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/memray/default.nix b/pkgs/development/tools/memray/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  disabledTestPaths = [
> +    # Very time-consuming and some tests fails (performance-related?)
> +    "tests/integration/test_main.py"
> +  ];
> +
> +  meta = with lib; {

Thanks for the feedback.
