From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackbox: 1.20181219 -> 2.0.0 and enable tests
Date: Tue, 10 Aug 2021 07:37:30 +0000
Message-ID: <133300.rc685768516@nixpkgs.nixlore.dev>
In-Reply-To: <133300.patch.f46d15905d79@nixpkgs.nixlore.dev>
References: <133300@nixpkgs.nixlore.dev> <133300.patch.f46d15905d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133300#discussion_r685768516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/blackbox/default.nix b/pkgs/applications/version-management/blackbox/default.nix
> @@ -1,24 +1,63 @@
> [...]
> +    git
> +    gnutar
> +    procps
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs tools
> +    patchShebangs bin

```suggestion
    patchShebangs bin tools
```
