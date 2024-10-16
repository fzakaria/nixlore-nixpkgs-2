From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-path: Drop default Perl package
Date: Wed, 16 Oct 2024 08:28:12 +0000
Message-ID: <254942.rc1802607539@nixpkgs.nixlore.dev>
In-Reply-To: <254942.patch.c24a05b00ee9@nixpkgs.nixlore.dev>
References: <254942@nixpkgs.nixlore.dev> <254942.patch.c24a05b00ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254942#discussion_r1802607539
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -73,6 +73,8 @@
>  
>  - `writeTextFile` now requires `executable` to be boolean, values like `null` or `""` will now fail to evaluate.
>  
> +- The default system path does not contain `perl` anymore. Users who still need the package have to add it to `environment.systemPackages` explicitly.

```suggestion
- `perl` has been removed from the default system path. Users can add it to `environment.systemPackages` explicitly.
```

.. and this addition should prob be in `rl-2411.section.md`
