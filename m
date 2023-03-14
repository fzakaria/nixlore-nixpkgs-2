From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracee: 0.11.0 -> 0.13.0
Date: Tue, 14 Mar 2023 09:31:13 +0000
Message-ID: <220216.rc1135249615@nixpkgs.nixlore.dev>
In-Reply-To: <220216.patch.27f407b4bbaf@nixpkgs.nixlore.dev>
References: <220216@nixpkgs.nixlore.dev> <220216.patch.27f407b4bbaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220216#discussion_r1135249615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -59,27 +56,33 @@ buildGoModule rec {
>    # see passthru.tests.integration
>    doCheck = false;
>  
> +  outputs = [ "out" "bin" "legacy" "lib" "share" ];

```suggestion
  outputs = [ "out" "lib" ];
```

That would probably easier to consume
