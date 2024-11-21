From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Thu, 21 Nov 2024 23:21:31 +0000
Message-ID: <237540.rc1853074607@nixpkgs.nixlore.dev>
In-Reply-To: <237540.r2452994361@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.r2452994361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1853074607
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix b/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      icon = "prism-model-checker";
> +      terminal = false;
> +      categories = [
> +        "Science"
> +        "Math"
> +      ];
> +      exec = "xprism";
> +      comment = finalAttrs.meta.description;

Meta shouldn't be referred in the deriv as it would cause a rebuild when it's changed (which is not supposed to happen)
