From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Mon, 28 Aug 2023 13:21:37 +0000
Message-ID: <250885.rc1307418828@nixpkgs.nixlore.dev>
In-Reply-To: <250885.rc1306885732@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.rc1306885732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1307418828
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/README.md b/pkgs/test/nixpkgs-check-by-name/README.md
> @@ -0,0 +1,96 @@
> +# Nixpkgs pkgs/by-name checker
> +
> +This directory implements a program to check the [validity](#validity-checks) of the `pkgs/by-name` Nixpkgs directory.

This path doesn't exist yet, maybe we could do this:

```suggestion
This directory implements a program to check the [validity](#validity-checks) of the `pkgs/by-name` Nixpkgs directory once introduced.
```

(now applied)
