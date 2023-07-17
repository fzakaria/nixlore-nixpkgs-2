From: "proofconstruction" <proofconstruction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a Readme in `lib`
Date: Mon, 17 Jul 2023 20:47:02 +0000
Message-ID: <244044.rc1265887383@nixpkgs.nixlore.dev>
In-Reply-To: <244044.patch.03431f1244a9@nixpkgs.nixlore.dev>
References: <244044@nixpkgs.nixlore.dev> <244044.patch.03431f1244a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244044#discussion_r1265887383
X-GitHub-Login: proofconstruction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -0,0 +1,72 @@
> [...]
> +These comments are processed using [nixdoc](https://github.com/nix-community/nixdoc) and [rendered in the Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#chap-functions).
> +The comment format is described in the nixdoc README [here](https://github.com/nix-community/nixdoc#comment-format).
> +
> +See the [chapter on contributing to the manual](https://nixos.org/manual/nixpkgs/#chap-contributing) for how to build the manual.
> +
> +## Running tests
> +
> +All library tests can run by building the derivation in [`tests/release.nix`](tests/release.nix):

```suggestion
All library tests can be run by building the derivation in [`tests/release.nix`](tests/release.nix):
```
