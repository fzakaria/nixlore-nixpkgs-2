From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 20:12:57 +0000
Message-ID: <140669.rc778359428@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.ddd47d641e64@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.ddd47d641e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778359428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -72,6 +72,10 @@ in
>    cockroachdb = handleTestOn ["x86_64-linux"] ./cockroachdb.nix {};
>    collectd = handleTest ./collectd.nix {};
>    consul = handleTest ./consul.nix {};
> +  containers-next = handleTest ./containers-next.nix {};
> +  containers-next-imperative = handleTest ./containers-next-imperative.nix {};
> +  container-migration = handleTest ./container-migration.nix {};

```suggestion
  containers-migration = handleTest ./containers-migration.nix {};
```

everything else is also called containers. 🙃
