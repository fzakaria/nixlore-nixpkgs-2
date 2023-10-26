From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.difference`: init
Date: Thu, 26 Oct 2023 09:55:31 +0000
Message-ID: <259065.rc1372902440@nixpkgs.nixlore.dev>
In-Reply-To: <259065.patch.50df7f977548@nixpkgs.nixlore.dev>
References: <259065@nixpkgs.nixlore.dev> <259065.patch.50df7f977548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259065#discussion_r1372902440
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -368,6 +369,58 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +        {
> +          context = "first argument";
> +          value = positive;
> +        }
> +        {
> +          context = "second argument";
> +          value = negative;
> +        }

```suggestion
        {
          context = "first argument (positive set)";
          value = positive;
        }
        {
          context = "second argument (negative set)";
          value = negative;
        }
```

Not 100% sure, but might be nice.
