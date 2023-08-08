From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt: init at 1.2.3
Date: Tue, 08 Aug 2023 17:35:32 +0000
Message-ID: <247714.rc1287450930@nixpkgs.nixlore.dev>
In-Reply-To: <247714.patch.192e29dcf8b9@nixpkgs.nixlore.dev>
References: <247714@nixpkgs.nixlore.dev> <247714.patch.192e29dcf8b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247714#discussion_r1287450930
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/dt/default.nix b/pkgs/tools/text/dt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  nativeBuildInputs = [ zigHook ];
> +
> +  passthru.tests.version = testers.testVersion { package = finalAttrs.dt; };
> +
> +  meta = {
> +    homepage = "https://dt.plumbing";
> +    description = "Duct tape for your unix pipes";

Please, can you add a longDescription? I copy-pasted this from their website:

```text
dt is a utility and programming language. The utility is intended for ergonomic in-the-shell execution. The language is straightforward (in the most literal sense) with a minimal syntax that allows for high-level, higher-order programming.

It's meant to supplement (not replace!) other tools like awk, sed, xargs, and shell built-ins. Something like the Perl one-liners popular yesteryear, but hopefully easier to read and reason through.

In particular dt is intended to be generally useful, with zero pretense of elegance. 
```

(obviously, break each paragraph in the 80-column limit.)
