From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bom: init at 0.4.1
Date: Fri, 17 Mar 2023 01:01:07 +0000
Message-ID: <221344.rc1139510481@nixpkgs.nixlore.dev>
In-Reply-To: <221344.patch.7dfa373eaad0@nixpkgs.nixlore.dev>
References: <221344@nixpkgs.nixlore.dev> <221344.patch.7dfa373eaad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221344#discussion_r1139510481
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/bom/default.nix b/pkgs/tools/admin/bom/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  # ldflags based on metadata from git and source
> +  preBuild = ''
> +    ldflags+=" -X sigs.k8s.io/release-utils/version.gitCommit=$(cat COMMIT)"
> +    ldflags+=" -X sigs.k8s.io/release-utils/version.buildDate=$(cat SOURCE_DATE_EPOCH)"
> +  '';
> +

```suggestion
```
