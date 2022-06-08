From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 31.0.0 -> 31.1.0
Date: Wed, 08 Jun 2022 16:12:15 +0000
Message-ID: <176854.rc892581364@nixpkgs.nixlore.dev>
In-Reply-To: <176854.patch.fc96793474dc@nixpkgs.nixlore.dev>
References: <176854@nixpkgs.nixlore.dev> <176854.patch.fc96793474dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176854#discussion_r892581364
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -45,15 +45,15 @@ assert with lib.strings; (
> [...]
>    src = fetchFromGitea {
>      domain = "repo.palemoon.org";
>      owner = "MoonchildProductions";
>      repo = "Pale-Moon";
>      rev = "${version}_Release";
>      fetchSubmodules = true;
> -    sha256 = "sha256-fIQAQCtjA/9Otft3e9Z4xWgE09sqsdArYQtZqmEgfTc=";
> +    sha256 = "sha256-82OvD4q89D0rxMdzPEabMGLXXtEt4A7P6p2gKi7o+oA=";

```suggestion
    sha256 = "sha256-x3n4OeZbnJCPCVjsZJW1nBYlsEYn6fXt80voYWQSNq4=";
```

Changed sha256 for the above rev change. Retested with that rev & still working. Someone lmk if the code suggestions aren't fine for commit-on-merge & automatic backport, then I'll apply them in an extra PR.
