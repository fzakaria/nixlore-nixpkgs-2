From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Thu, 12 Jan 2023 22:01:26 +0000
Message-ID: <209099.rc1068710366@nixpkgs.nixlore.dev>
In-Reply-To: <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1068710366
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -137,6 +141,84 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +
> +    - (Identity) The neutral "./." value is the neutral identity for normalised paths:
> +
> +          subpath.join [ ] == "./."
> +          subpath.join [ (subpath.normalise p) "./." ] == subpath.normalise p
> +          subpath.join [ "./." (subpath.normalise p) ] == subpath.normalise p
> +
> +    - (Normalised) The result is normalised according to `subpath.normalise`:

```suggestion
    - Normalisation – the result is normalised according to `subpath.normalise`:
```
Please add a link.
