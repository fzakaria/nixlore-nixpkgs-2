From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 10:46:33 +0000
Message-ID: <205190.rc1049487466@nixpkgs.nixlore.dev>
In-Reply-To: <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049487466
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/prop.sh b/lib/path/tests/prop.sh
> @@ -0,0 +1,186 @@
> [...]
> +debug=0
> +
> +# Fine tuning of the path generator in ./generate.awk
> +# These values were chosen to balance the number of generated invalid paths
> +# to the variance in generated paths. Set debug=2 just above to see the paths
> +extradotweight=64   # The larger this value, the more dots are generated
> +extraslashweight=64 # The larger this value, the more slashes are generated
> +extranullweight=16  # The larger this value, the shorter the generated strings

```suggestion
extradotweight=64   # Larger value: more dots
extraslashweight=64 # Larger value: more slashes
extranullweight=16  # Larger value: shorter strings
```
Repeating words is really distracting from what you want to say.
