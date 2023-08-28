From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Mon, 28 Aug 2023 04:14:55 +0000
Message-ID: <250885.rc1306887590@nixpkgs.nixlore.dev>
In-Reply-To: <250885.patch.34c8b0a8e5fb@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.patch.34c8b0a8e5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306887590
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/README.md b/pkgs/test/nixpkgs-check-by-name/README.md
> @@ -0,0 +1,96 @@
> [...]
> +  - `<NIXPKGS>`: The path to the Nixpkgs to check
> +- Exit code:
> +  - `0`: If the [validation](#validity-checks) is successful
> +  - `1`: If the [validation](#validity-checks) is not successful
> +  - `2`: If an unexpected I/O error occurs
> +- Standard error:
> +  - Error messages if validation is not successful
> +  - Confirmation messages in any case

```suggestion
  - Informative messages
  - Error messages if validation is not successful
```

Confirmation makes me think of it as an interactive tool.
