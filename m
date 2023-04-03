From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.torchaudio: init at 2.0.1
Date: Mon, 03 Apr 2023 09:13:43 +0000
Message-ID: <224323.rc1155694840@nixpkgs.nixlore.dev>
In-Reply-To: <224323.patch.1a8b3250b323@nixpkgs.nixlore.dev>
References: <224323@nixpkgs.nixlore.dev> <224323.patch.1a8b3250b323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224323#discussion_r1155694840
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  BUILD_SOX=0;
> +  BUILD_KALDI=0;
> +  BUILD_RNNT=0;
> +  BUILD_CTC_DECODER=0;
> +
> +  dontUseCmakeConfigure = true;
> +
> +  doCheck = false; # requires sox backend

I think it is better to set these options as arguments of this file.
torchaudio can support CUDA. 
Could you add the option of CUDA?
