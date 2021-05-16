From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tts: 0.0.12 -> 0.0.13
Date: Sun, 16 May 2021 00:50:47 +0000
Message-ID: <123016.rc633023733@nixpkgs.nixlore.dev>
In-Reply-To: <123016.patch.080bfc35f83f@nixpkgs.nixlore.dev>
References: <123016@nixpkgs.nixlore.dev> <123016.patch.080bfc35f83f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123016#discussion_r633023733
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -12,61 +12,41 @@
> [...]
> -    sed -i -e 's!numpy==[^"]*!numpy!' requirements.txt setup.py
> -    sed -i -e 's!umap-learn==[^"]*!umap-learn!' requirements.txt setup.py
> -    # Not required for building/installation but for their development/ci workflow
> -    sed -i -e '/black/d' requirements.txt
> -    sed -i -e '/isor/d' requirements.txt
> -    sed -i -e '/pylint/d' requirements.txt
> -    sed -i -e '/cardboardlint/d' requirements.txt setup.py
> +    sed -i -e 's!librosa==[^"]*!librosa!' requirements.txt

could this get upstreamed?

e.g. they say `librosa==0.7.2` is needed but we have `0.8.0` and it still works
