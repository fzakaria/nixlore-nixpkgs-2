From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: init at 1.0.4
Date: Thu, 08 Dec 2022 16:31:40 +0000
Message-ID: <205008.rc1043558589@nixpkgs.nixlore.dev>
In-Reply-To: <205008.rc1042829219@nixpkgs.nixlore.dev>
References: <205008@nixpkgs.nixlore.dev> <205008.rc1042829219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205008#discussion_r1043558589
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    sha256 = "sha256-hPRwjyARaJIjW6YSC7PdPgyao96lSHd5JGEtBLLM+Rg=";
> +  };
> +
> +  patches = [ ./download-models.patch ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildInputs = [ SDL2 ];

Thanks, I missed that. I wonder why Ofborg passed though? :thinking:
