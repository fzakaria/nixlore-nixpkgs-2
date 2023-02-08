From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 08 Feb 2023 00:19:14 +0000
Message-ID: <194345.rc1099460815@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1099050166@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1099050166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1099460815
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/binarycache.section.md b/doc/builders/images/binarycache.section.md
> @@ -0,0 +1,49 @@
> [...]
> +
> +Copy the resulting directory to the other machine, `host2`:
> +
> +```shellSession
> +scp result host2:/tmp/hello-cache
> +```
> +
> +Build the derivation using the flat-file binary cache on the other machine, `host2`:

Done
