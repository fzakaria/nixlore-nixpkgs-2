From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tuxfetch: init at 0.1.0
Date: Tue, 17 May 2022 14:49:24 +0000
Message-ID: <173307.rc874919124@nixpkgs.nixlore.dev>
In-Reply-To: <173307@nixpkgs.nixlore.dev>
References: <173307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173307#discussion_r874919124
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tuxfetch/default.nix b/pkgs/tools/misc/tuxfetch/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = version;
> +    sha256 = "1xlcnyy7zcnq78d9fv6k3vsawvbwzvailp21qskzsbpx299h3wpc";
> +  };
> +
> +  cargoSha256 = "161nhazif24f7m555khmdvp9as2kndd47aisi8nbdwx91advyzkf";
> +
> +  meta = with lib; {
> +    description = " A command-line system information tool written in rust";

```suggestion
    description = "Command-line tool to get system information";
```

The "consumers" usually don't care about the programming language.
