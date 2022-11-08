From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lls: init at 0.1.0
Date: Tue, 08 Nov 2022 16:01:42 +0000
Message-ID: <200214.rc1016827604@nixpkgs.nixlore.dev>
In-Reply-To: <200214.patch.b5a6fbbcffc1@nixpkgs.nixlore.dev>
References: <200214@nixpkgs.nixlore.dev> <200214.patch.b5a6fbbcffc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200214#discussion_r1016827604
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/lls/default.nix b/pkgs/applications/networking/lls/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "badb937f8c35c2dccc2ae259608cfb606a837f3e";
> +    hash = "sha256-Aq0MGhzSoJCkM0Wt/r5JSOz96LyRSgSryD7+m4aFZEA=";
> +  };
> +
> +  cargoSha256 = "sha256-WY4MnPNDWFEzFOehm7TqCL05Ea6n93f8VWBTOuqjBAg=";
> +
> +  meta = with lib; {
> +    description = "lls - list listening sockets";

```suggestion
    description = "Tool to list listening sockets";
```

> meta.description should: Not start with the package name.

(see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes)
