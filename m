From: "proofconstruction" <proofconstruction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a Readme in `lib`
Date: Mon, 17 Jul 2023 20:39:52 +0000
Message-ID: <244044.rc1265880614@nixpkgs.nixlore.dev>
In-Reply-To: <244044.patch.03431f1244a9@nixpkgs.nixlore.dev>
References: <244044@nixpkgs.nixlore.dev> <244044.patch.03431f1244a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244044#discussion_r1265880614
X-GitHub-Login: proofconstruction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -0,0 +1,72 @@
> [...]
> +  These are defined in the file [`lists.nix`](lists.nix).
> +
> +- Aliases:
> +  Attributes that point to an attribute of the same name in some sub-library.
> +
> +  Example: `lib.take` is an alias for `lib.lists.take`.
> +
> +Most files this directory are definitions of sub-libraries, but there are a few others:

```suggestion
Most files in this directory are definitions of sub-libraries, but there are a few others:
```
