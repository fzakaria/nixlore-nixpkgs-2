From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Fri, 17 Nov 2023 11:54:42 +0000
Message-ID: <238331.rc1397161930@nixpkgs.nixlore.dev>
In-Reply-To: <238331.patch.e9423565388e@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.patch.e9423565388e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1397161930
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
> @@ -64,6 +64,33 @@ lib.runTests (
>    testunix = mseteq unix (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ cygwin ++ redox);
>  })
>  
> +
> +# Uncomment after 23.11

I think this needs to be in sync with the other uncomment comment.

```suggestion
# Uncomment after 23.05 EOL in January 2024
```
