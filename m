From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 12:50:23 +0000
Message-ID: <216245.rc2686283565@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc2681288671@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc2681288671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686283565
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +      };
> +    };
> +
> +  # wrap howdy and howdy-gtk
> +  py = python3.withPackages (p: [
> +    p.dlib
> +    p.elevate
> +    p.face-recognition.override

Looks like a missed remnant, removed.
