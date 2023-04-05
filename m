From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlcad: init at 7.34.0
Date: Wed, 05 Apr 2023 11:34:43 +0000
Message-ID: <224810.rc1158389934@nixpkgs.nixlore.dev>
In-Reply-To: <224810.patch.2e601f71d7de@nixpkgs.nixlore.dev>
References: <224810@nixpkgs.nixlore.dev> <224810.patch.2e601f71d7de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224810#discussion_r1158389934
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/brlcad/default.nix b/pkgs/applications/graphics/brlcad/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "-DBRLCAD_ENABLE_STRICT=OFF"
> +    "-DCMAKE_BUILD_TYPE=Release"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://brlcad.org";
> +    description = "BRL-CAD is a powerful cross-platform open source combinatorial solid modeling system";
> +    license = licenses.free;

```suggestion
    license = licenses.lgpl21Plus;
```

Or even a list?
