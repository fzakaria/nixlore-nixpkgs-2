From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: init at 2020-03-26
Date: Sun, 31 May 2020 17:53:28 +0000
Message-ID: <89192.rc432969226@nixpkgs.nixlore.dev>
In-Reply-To: <89192.patch.8ea4f5dea393@nixpkgs.nixlore.dev>
References: <89192@nixpkgs.nixlore.dev> <89192.patch.8ea4f5dea393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89192#discussion_r432969226
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/gem/default.nix b/pkgs/applications/audio/pd-plugins/gem/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "Gem";
> +    rev = "f38748d71bfca00e4d2b2f31d6c4e3759c03d599";
> +    sha256 = "0bkky5fk0a836bapslrgzil272iq9y704y7hw254cfq5ffjd4qjy";
> +  };
> +
> +  # https://github.com/umlaeute/Gem/pull/251
> +  patches = [
> +    ./0001-Update-discovery-of-OpenGL-GLU-GLUT-libraries.patch

It'd be nice if:

1. The comment was a bit more informative, and if it was right above the patch
2. You'd use `fetchpatch` with this URL:

https://github.com/umlaeute/Gem/commit/343a486c2b5c3427696f77aeabdff440e6590fc7.diff
