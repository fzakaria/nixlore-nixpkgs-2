From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 10:27:58 +0000
Message-ID: <205190.rc1049469421@nixpkgs.nixlore.dev>
In-Reply-To: <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049469421
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/generate.awk b/lib/path/tests/generate.awk
> @@ -0,0 +1,66 @@
> +# AWK script to generate random path-like strings, separated by null characters
> +# Customizable variables are (all default to 0):
> +# - seed: Specifies the deterministic random seed to use for generation
> +# - count: The number of paths to generate
> +# - extradotweight: Gives extra weight to dots being generated
> +# - extraslashweight: Gives extra weight to slashes being generated
> +# - extranullweight: Gives extra weight to null being generated,
> +#   therefore making paths shorter

```suggestion
# Customizable variables (all default to 0):
# - seed: Deterministic random seed to use for generation
# - count: Number of paths to generate
# - extradotweight: Give extra weight to dots being generated
# - extraslashweight: Give extra weight to slashes being generated
# - extranullweight: Give extra weight to null being generated, making paths shorter
```
