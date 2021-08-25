From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tsfresh: init at 0.17.0
Date: Wed, 25 Aug 2021 11:33:56 +0000
Message-ID: <102455.rc695664232@nixpkgs.nixlore.dev>
In-Reply-To: <102455.patch.93d2cd629b98@nixpkgs.nixlore.dev>
References: <102455@nixpkgs.nixlore.dev> <102455.patch.93d2cd629b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102455#discussion_r695664232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Time Series Feature extraction based on scalable hypothesis tests";
> +    homepage = "https://github.com/blue-yonder/tsfresh";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ evax ];
> +    platforms = platforms.unix;

```suggestion
```

We no longer set this for buildPythonPackage except if it is not unix.
