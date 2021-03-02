From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssm-agent: 2.3.1319.0 -> 3.0.755.0
Date: Tue, 02 Mar 2021 23:49:57 +0000
Message-ID: <114874.rc585996793@nixpkgs.nixlore.dev>
In-Reply-To: <114874.patch.29b99a22a5e0@nixpkgs.nixlore.dev>
References: <114874@nixpkgs.nixlore.dev> <114874.patch.29b99a22a5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114874#discussion_r585996793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-agent/default.nix b/pkgs/applications/networking/cluster/ssm-agent/default.nix
> @@ -1,63 +1,109 @@
> [...]
> +
> +    # They used constants from another package that I couldn't figure
> +    # out how to resolve, so hardcoded the constants.
> +    ./0002-version-gen-don-t-use-unnecessary-constants.patch
> +  ];
> +
> +  preConfigure = ''
> +    rm -rf ./Tools/src/goreportcard

```suggestion
    rm -r ./Tools/src/goreportcard
```
