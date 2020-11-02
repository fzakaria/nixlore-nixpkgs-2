From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tsfresh: init at 0.17.0
Date: Mon, 02 Nov 2020 10:14:21 +0000
Message-ID: <102455.rc515867517@nixpkgs.nixlore.dev>
In-Reply-To: <102455.patch.93d2cd629b98@nixpkgs.nixlore.dev>
References: <102455@nixpkgs.nixlore.dev> <102455.patch.93d2cd629b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102455#discussion_r515867517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    distributed
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Time Series Feature extraction based on scalable hypothesis tests";
> +    homepage = "https://github.com/blue-yonder/tsfresh";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ evax ];

You are missing platforms.
