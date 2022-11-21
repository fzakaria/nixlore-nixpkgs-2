From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: install man pages
Date: Mon, 21 Nov 2022 20:52:06 +0000
Message-ID: <202233.rc1028504682@nixpkgs.nixlore.dev>
In-Reply-To: <202233.patch.2ad8652ef2b6@nixpkgs.nixlore.dev>
References: <202233@nixpkgs.nixlore.dev> <202233.patch.2ad8652ef2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202233#discussion_r1028504682
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -69,6 +69,7 @@ python3Packages.buildPythonApplication rec {
>  
>    # see: https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-1131643663
>    nativeBuildInputs = [
> +    python3Packages.sphinxHook

```suggestion
    sphinxHook
```

Import the top-level attribute instead.
