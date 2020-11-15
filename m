From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts: init at unstable-2020-06-17
Date: Sun, 15 Nov 2020 03:00:08 +0000
Message-ID: <103851.rc523675593@nixpkgs.nixlore.dev>
In-Reply-To: <103851.rc523650277@nixpkgs.nixlore.dev>
References: <103851@nixpkgs.nixlore.dev> <103851.rc523650277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103851#discussion_r523675593
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    export HOME=$TMPDIR
> +    sed -i -e 's!tensorflow==.*!tensorflow!' requirements.txt
> +    sed -i -e 's!librosa==[^"]*!librosa!' requirements.txt setup.py
> +    sed -i -e 's!unidecode==[^"]*!unidecode!' requirements.txt setup.py
> +    sed -i -e 's!bokeh==[^"]*!bokeh!' requirements.txt setup.py
> +    sed -i -e 's!numba==[^"]*!numba!' requirements.txt setup.py
> +    sed -i -e '/pylint/d' requirements.txt setup.py
> +    sed -i -e '/cardboardlint/d' requirements.txt setup.py

How is this solved?
