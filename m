From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 10:56:24 +0000
Message-ID: <205190.rc1049497820@nixpkgs.nixlore.dev>
In-Reply-To: <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049497820
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.sh b/lib/path/tests/prop.sh
> @@ -0,0 +1,186 @@
> [...]
> +# The number of random paths to generate. This specific number was chosen to
> +# be fast enough while still generating enough variety to detect bugs.
> +count=500
> +
> +# Set this to 1 or 2 to enable debug output
> +debug=0
> +
> +# Fine tuning of the path generator in ./generate.awk

```suggestion
```

That should be clear from both the call itself as well as the documentation of the script.
See the other comments on hard-coding context, which may change underneath, into comments, which will go stale.
