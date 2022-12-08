From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: init at 1.0.4
Date: Thu, 08 Dec 2022 15:40:18 +0000
Message-ID: <205008.rc1043503188@nixpkgs.nixlore.dev>
In-Reply-To: <205008.rc1043387212@nixpkgs.nixlore.dev>
References: <205008@nixpkgs.nixlore.dev> <205008.rc1043387212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205008#discussion_r1043503188
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ggerganov";
> +    repo = pname;
> +    rev = "3996ecc156486fb93ff505c01090d13192e72aa2";
> +    sha256 = "sha256-hPRwjyARaJIjW6YSC7PdPgyao96lSHd5JGEtBLLM+Rg=";
> +  };
> +
> +  patches = [ ./download-models.patch ];

Thanks. Done.
