From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Mon, 12 Jun 2023 22:46:20 +0000
Message-ID: <237439.rc1227314655@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1227314655
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -230,185 +230,43 @@ There are a few naming guidelines:
> [...]
> +```nix
> +  libfoo = callPackage ../unit/li/libfoo/package.nix {
> +    libbar = libbar_2;
> +  };
> +```
>  
> -**Else:**
> +### Existing hierarchy {#sec-hierarchy}

I think it's fair to remove the current categorization stuff. What I'm missing here though is some information about when to use the old hierarchy
