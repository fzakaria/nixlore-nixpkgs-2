From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Sun, 08 Jan 2023 03:15:55 +0000
Message-ID: <208333.rc1064075578@nixpkgs.nixlore.dev>
In-Reply-To: <208333.rc1064072129@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.rc1064072129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1064075578
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      curl
> +      gnugrep
> +      gnused
> +      iproute2
> +      jq
> +      wireguard-tools
> +    ];
> +    execer = [

Not sure if we're on same page. In this case I mean the ones defined in wgnord:

```bash
alias query="curl -s -H 'User-Agent: NordApp Linux 3.12.0 Linux 5.4.0-58-generic'"
```

from https://github.com/phirecc/wgnord/blob/79c4754f9564e6e8e6a3723d2d37d08b67abd2ea/wgnord#L2

So the resholve directive is just saying, "yes, parse aliases to resolve into them".
