From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: switch to pull_request_target
Date: Wed, 28 Apr 2021 00:08:05 +0000
Message-ID: <120959.rc621711109@nixpkgs.nixlore.dev>
In-Reply-To: <120959.patch.15be48209151@nixpkgs.nixlore.dev>
References: <120959@nixpkgs.nixlore.dev> <120959.patch.15be48209151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120959#discussion_r621711109
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -1,7 +1,7 @@
>  name: "Checking EditorConfig"

This will need restrictions on what it can do, for example:

```suggestion
permissions: read-all
```
