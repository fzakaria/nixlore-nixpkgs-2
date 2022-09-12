From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eartag: init at 0.2.1
Date: Mon, 12 Sep 2022 02:10:38 +0000
Message-ID: <190693.rc967936430@nixpkgs.nixlore.dev>
In-Reply-To: <190693.rc967739376@nixpkgs.nixlore.dev>
References: <190693@nixpkgs.nixlore.dev> <190693.rc967739376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190693#discussion_r967936430
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/eartag/default.nix b/pkgs/applications/audio/eartag/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    pygobject3
> +    eyeD3
> +    pillow
> +    mutagen
> +    pytaglib
> +    python_magic

Ah, got it.
