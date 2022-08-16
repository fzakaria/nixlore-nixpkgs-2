From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 16 Aug 2022 14:26:29 +0000
Message-ID: <186917.rc946848998@nixpkgs.nixlore.dev>
In-Reply-To: <186917.rc946771057@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.rc946771057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r946848998
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/vosk/kaldi.nix b/pkgs/tools/audio/vosk/kaldi.nix
> @@ -0,0 +1,125 @@
> [...]
> +      "--enable-far"
> +      "--enable-ngram-fsts"
> +      "--enable-lookahead-fsts"
> +      "--with-pic"
> +    ];
> +  });
> +
> +  # pinned in kaldi/tools/Makefile

That is for upstream to decide. How could this be not pinned in nixpkgs? Every fetcher/FOD needs an output hash.
