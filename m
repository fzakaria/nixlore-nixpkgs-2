From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a Readme in `lib`
Date: Mon, 17 Jul 2023 22:13:23 +0000
Message-ID: <244044.rc1265952609@nixpkgs.nixlore.dev>
In-Reply-To: <244044.patch.03431f1244a9@nixpkgs.nixlore.dev>
References: <244044@nixpkgs.nixlore.dev> <244044.patch.03431f1244a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244044#discussion_r1265952609
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -0,0 +1,72 @@
> [...]
> +```bash
> +nix-build tests/release.nix
> +```
> +
> +Some commands for quicker iteration over parts of the test suite are also available:
> +
> +```bash
> +# Run all evaluation unit tests in tests/misc.nix

```suggestion
# Run all evaluation unit tests in tests/misc.nix
# if the resulting list is empty, all tests passed
```

See the file.
