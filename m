From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.graphtage: init at 0.2.5
Date: Sat, 27 Feb 2021 11:08:14 +0000
Message-ID: <114546.rc584107217@nixpkgs.nixlore.dev>
In-Reply-To: <114546.rc584106041@nixpkgs.nixlore.dev>
References: <114546@nixpkgs.nixlore.dev> <114546.rc584106041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114546#discussion_r584107217
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphtage/default.nix b/pkgs/development/python-modules/graphtage/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  propagatedBuildInputs = [
> +    colorama
> +    intervaltree
> +    json5
> +    pyyaml
> +    scipy
> +    tqdm
> +    typing-extensions

I believe, it's required, yes. If I strip it from `setup.py`, testing fails using 3.9
