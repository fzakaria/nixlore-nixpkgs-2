From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 3.38.1 -> 4.4.0
Date: Wed, 18 Oct 2023 15:11:29 +0000
Message-ID: <257696.rc1364061976@nixpkgs.nixlore.dev>
In-Reply-To: <257696.patch.0f05d404c248@nixpkgs.nixlore.dev>
References: <257696@nixpkgs.nixlore.dev> <257696.patch.0f05d404c248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257696#discussion_r1364061976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/syslog-ng/default.nix b/pkgs/tools/system/syslog-ng/default.nix
> @@ -1,29 +1,82 @@
> [...]
> +    requests-oauthlib
> +    rsa
> +    six
> +    urllib3
> +    websocket-client
> +    ply
> +  ];
> +  myPy3 = (python3.withPackages python-deps);

```
  py = python3.withPackages python-deps;
```
those are noops, also naming this mypy can create confusion with mypy. Also I don't think this works for cross.
