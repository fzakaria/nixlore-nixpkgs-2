From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 10:26:52 +0000
Message-ID: <205190.rc1049468275@nixpkgs.nixlore.dev>
In-Reply-To: <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.patch.0667ef5dd5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049468275
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/generate.awk b/lib/path/tests/generate.awk
> @@ -0,0 +1,66 @@
> +# AWK script to generate random path-like strings, separated by null characters

```suggestion
# Generate random path-like strings, separated by null characters.
```

It should be clear from the file suffix that this is AWK.
