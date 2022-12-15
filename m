From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 10:55:10 +0000
Message-ID: <205190.rc1049496507@nixpkgs.nixlore.dev>
In-Reply-To: <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049496507
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.sh b/lib/path/tests/prop.sh
> @@ -0,0 +1,186 @@
> [...]
> +}
> +
> +if [[ "$debug" -ge 1 ]]; then
> +    echo >&2 "Generating $count random path-like strings"
> +fi
> +
> +# The awk script generates a stream of null-terminated path-like strings
> +# We read entry-by-entry into bash write it to a file and the strings array

```suggestion
# Read stream of null-terminated strings entry-by-entry into bash,
# write it to a file and the `strings` array.
```

All the context (i.e. implementation of called program) may change and the comment will get stale.
