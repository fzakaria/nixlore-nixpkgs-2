From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: Fix shellcheck lint
Date: Wed, 17 Nov 2021 22:09:02 +0000
Message-ID: <145830.rc751676213@nixpkgs.nixlore.dev>
In-Reply-To: <145830.rc751646535@nixpkgs.nixlore.dev>
References: <145830@nixpkgs.nixlore.dev> <145830.rc751646535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145830#discussion_r751676213
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitignore b/.gitignore
> @@ -9,6 +9,7 @@ result-*
>  /doc/NEWS.txt
>  /doc/manual.html
>  /doc/manual.pdf
> +/nixpkgs.iml

```suggestion

# JetBrains IDEA module declaration file
/nixpkgs.iml
```

Git's intent was for these to be in user gitignores, but that's not what's done in practice, fwiw.
