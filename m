From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 10:29:32 +0000
Message-ID: <205190.rc1049470915@nixpkgs.nixlore.dev>
In-Reply-To: <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049470915
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/generate.awk b/lib/path/tests/generate.awk
> @@ -0,0 +1,66 @@
> [...]
> +# - extranullweight: Gives extra weight to null being generated,
> +#   therefore making paths shorter
> +#
> +# Can be called with
> +#
> +#     awk -f ./generate.awk -v <variable>=<value> \
> +#       | tr '\0' '\n'
> +#

```suggestion
# Invocation:
#
#     awk -f ./generate.awk -v <variable>=<value> | tr '\0' '\n'
#
```
This should go before the parameter listing. It's weird to see the details before knowing that (or how in principle) you can even specify these details.
