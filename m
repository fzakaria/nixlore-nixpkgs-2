From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.torchaudio: init at 2.0.1
Date: Mon, 03 Apr 2023 17:40:50 +0000
Message-ID: <224323.rc1156263924@nixpkgs.nixlore.dev>
In-Reply-To: <224323.rc1155694840@nixpkgs.nixlore.dev>
References: <224323@nixpkgs.nixlore.dev> <224323.rc1155694840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224323#discussion_r1156263924
X-GitHub-Login: veprbl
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

Currently, none of these can be enabled, as they cause build issues that need to be resolved.

The CUDA support is needed, I agree.
