From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: improve Rust language guide
Date: Wed, 03 Nov 2021 16:12:38 +0000
Message-ID: <141288.rc742106180@nixpkgs.nixlore.dev>
In-Reply-To: <141288.patch.ef2bcab79f2c@nixpkgs.nixlore.dev>
References: <141288@nixpkgs.nixlore.dev> <141288.patch.ef2bcab79f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141288#discussion_r742106180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -871,76 +871,108 @@ rustc 1.26.0-nightly (188e693b3 2018-03-26)
> [...]
> +  nativeBuildInputs = [
> +    rust-bin.stable.latest.minimal
> +  ];
>  
> -Imperatively, the latest stable version can be installed with the following command:
> +  src = fetchFromGitHub {
> +    owner = "BurntSushi";
> +    repo = pname;

```suggestion
    repo = "ripgrep";
```
