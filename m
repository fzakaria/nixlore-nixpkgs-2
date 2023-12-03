From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-debug-adapter: init at 1.0.5
Date: Sun, 03 Dec 2023 19:11:34 +0000
Message-ID: <259741.rc1413185750@nixpkgs.nixlore.dev>
In-Reply-To: <259741.patch.e6656031649f@nixpkgs.nixlore.dev>
References: <259741@nixpkgs.nixlore.dev> <259741.patch.e6656031649f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259741#discussion_r1413185750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perl-debug-adapter/package.nix b/pkgs/by-name/pe/perl-debug-adapter/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  meta = {
> +    # Upstream doesn't provide an official 1 line description, so this is a
> +    # certain paraphrase over one of the sentences in the README.
> +    description = "Debug adapter, invokes perl -d and handles communication with VS Code or other editors";
> +    inherit (src.meta) homepage;
> +    changelog = "${src.meta.homepage}/blob/${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/Nihilus118/perl-debug-adapter/blob/${version}/CHANGELOG.md";
```
you can't click or copy that
