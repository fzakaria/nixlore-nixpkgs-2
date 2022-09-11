From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eartag: init at 0.2.1
Date: Sun, 11 Sep 2022 13:43:36 +0000
Message-ID: <190693.rc967831191@nixpkgs.nixlore.dev>
In-Reply-To: <190693.rc967739376@nixpkgs.nixlore.dev>
References: <190693@nixpkgs.nixlore.dev> <190693.rc967739376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190693#discussion_r967831191
X-GitHub-Login: SuperSandro2000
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

No, this is not strange. python_magic is an alias which is forbidden in nixpkgs but not on your local config.

```suggestion
    python-magic
```
